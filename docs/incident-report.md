# Incident Report

## Timeline

- November 19, 13:58 GMT+1 – commit e6367fa
  Pipeline failed at the deployment job with exit code 1.
- November 19, 14:04 GMT+1 – ade9f50
  Another pipeline failure occurred at the deployment job after analysis and an attempt to fix the issue.
- November 19, 14:14 GMT+1 – 0228887
  Successful pipeline execution.

## Cause

The first job failed with:

```text
Deploy the Infrastructure and the App
Process completed with exit code 1.
```

This did not provide enough evidence to conclude what the underlying issue was.

After analysing the problem, the developer attempted to fix the pipeline by removing unused parameters. However, a new error occurred in the subsequent run.

```text
Build and Test: SUCCESS
Deploy: FAILURE
Process completed with exit code 1.
```

After comparing the changes and reviewing the Git diff, some of the evidence in git diff pointed towards a possible mismatch between the infrastructure templates and their parameters, or an incomplete fix.

After manual checks and further corrections, the pipeline ran successfully.

The root cause could not be determined from the log data alone a manual control was needed to correctly identify the problem.

The Container Apps deployment failed because its Bicep template and parameter file did not agree.

## What I am doing about it

- Removing unnecessary alert parameters and files.
- Rerunning the pipeline to verify the changes.
- Planning to implement Bicep template checks and validation in the future.
- Planing to improve logging

## AI Support

I asked AI to help me investigate the first failed run because I couldn't identify the error myself.

AI analysed the code and recommended some possible causes. This helped me form a hypothesis that an infrastructure or parameter related issue had been introduced in the latest merge.

AI didn't get anything fundamentally wrong, but it couldn't identify the exact problem based only on the available logs. It was necessary to inspect the changes, investigate the problem and compare what had changed between the two latest builds.

AI also did a great job comparing the changes and going through all the Git diff data collected.
