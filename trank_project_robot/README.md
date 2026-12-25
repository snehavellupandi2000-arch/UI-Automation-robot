# Trank Project Robot – UI Automation Framework

Starter Robot Framework + SeleniumLibrary project for UI automation of the Trank Technologies website.

## Before running
1. Update `config/config.robot` with the correct base URL and browser.
2. Inspect the website and replace every `REPLACE_WITH_REAL_LOCATOR` placeholder in `resources/pages/`.
3. Add page-specific keywords in the relevant resource file.
4. Add test steps and assertions in the corresponding `tests/*.robot` suite.
5. Do not commit passwords, tokens, `.env` files, or local virtual environments.

## Setup (Windows CMD)
```cmd
cd D:\trank_project_robot
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

## Run tests
Run all suites:
```cmd
robot --outputdir results tests/
```

Run one suite:
```cmd
robot --outputdir results tests/test_blog_category.robot
```

Run with headless Chrome locally:
```cmd
robot --variable BROWSER:headlesschrome --outputdir results tests/
```

Robot Framework creates `report.html`, `log.html`, and `output.xml` in the output directory.

## GitHub
Create an empty GitHub repository, then run:
```cmd
git init
git add .
git commit -m "Initial Robot Framework UI automation structure"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
git push -u origin main
```

## CI
The workflow at `.github/workflows/robot-tests.yml` runs on pushes and pull requests to `main`, and can also be started manually from the GitHub Actions tab. It uploads Robot Framework results as a workflow artifact, including when tests fail.

## Important
The generated test cases are templates, not finished tests. They will only perform the shared page-ready check until you add real locators, page keywords, and assertions. The CI job will correctly report failures from invalid locators or failing assertions once you add executable test steps.
