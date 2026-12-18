"""
Module 2 · Researcher: research the company

    In:   company and role, like "Zoho", "Software Developer"; wider is True when the agent tries again
    Out:  {"skills": [{"skill": "Python", "importance": "must", "source": "https://..."}, ... up to 8],
           "sources": ["https://...", ...]}

Check it:  python check.py researcher     or     python check.py researcher "Infosys" "Data Analyst"
"""
# ---- The tools this file uses ----
import os
from typing import Literal

from dotenv import load_dotenv
from langchain_groq import ChatGroq
from pydantic import BaseModel, Field
from tavily import TavilyClient

load_dotenv()


# ---- The shape we want the AI to give back ----
class Skill(BaseModel):
    skill: str = Field(description="a short skill name, like 'Python' or 'System design'")
    importance: Literal["must", "nice"] = Field(description="'must' if the pages say it is required, else 'nice'")
    source: str = Field(description="the URL of the page that mentions this skill")


class SkillList(BaseModel):
    skills: list[Skill] = Field(description="up to 8 skills")


# ---- The function the agent calls ----
def research_company(company, role, wider=False):
    # 1. Search the web: three ways, or one wider search when the agent tries again
    if wider:
        queries = [f"{role} fresher skills required India"]
    else:
        queries = [
            f"{company} {role} job requirements skills",
            f"{company} {role} interview experience questions",
            f"{company} hiring process {role} freshers",
        ]
    tavily = TavilyClient(api_key=os.environ["TAVILY_API_KEY"])
    pages = []
    for q in queries:
        pages += tavily.search(q, max_results=3)["results"]

    # 2. Put the pages together, short, each with its URL
    notes = "\n\n".join(f"URL: {p['url']}\n{p['content'][:800]}" for p in pages)

    # 3. Ask the AI for the skills the pages actually mention
    llm = ChatGroq(model=os.environ["GROQ_MODEL"], temperature=0, reasoning_effort="low", max_retries=4)
    prompt = (
        f"These web pages are about the {role} role at {company}.\n"
        "List up to 8 skills that these pages actually mention for this role. "
        "Do not invent skills. Mark each one 'must' if the pages say it is required, "
        "otherwise 'nice'. For each skill, give the URL of the page that mentions it.\n\n"
        + notes
    )
    result = llm.with_structured_output(SkillList, method="json_schema", strict=True).invoke(prompt)

    # 4. Return plain Python data, exactly as the card says
    return {
        "skills": [s.model_dump() for s in result.skills[:8]],
        "sources": list(dict.fromkeys(p["url"] for p in pages)),
    }
