//
//  InstallAgentDefaultsTests.swift
//  SkillsBuddyTests
//

import Testing
@testable import Skills_Buddy

struct InstallAgentDefaultsTests {
    private let claudeCode = AgentDefinition(key: "claude-code", displayName: "Claude Code", globalSkillsPath: "~/.claude/skills/", homepage: nil)
    private let codex = AgentDefinition(key: "codex", displayName: "Codex", globalSkillsPath: "~/.agents/skills/", homepage: nil)
    private let zed = AgentDefinition(key: "zed", displayName: "Zed", globalSkillsPath: "~/.agents/skills/", homepage: nil)
    private let projectOnly = AgentDefinition(key: "eve", displayName: "Eve", globalSkillsPath: nil, homepage: nil)

    private var agents: [AgentDefinition] { [claudeCode, codex, zed, projectOnly] }

    @Test func theSheetsLastPickWinsOverTheCLIs() {
        let keys = SkillLibrary.defaultInstallAgentKeys(saved: ["claude-code"], lastCLIPick: ["eve"], among: agents)
        #expect(keys == ["claude-code"])
    }

    @Test func theCLIsPickIsUsedUntilTheSheetHasOne() {
        let keys = SkillLibrary.defaultInstallAgentKeys(saved: [], lastCLIPick: ["eve"], among: agents)
        #expect(keys == ["eve"])
    }

    @Test func agentsNoLongerOfferedAreDroppedFromThePick() {
        // Only an agent that isn't offered: fall through to the CLI's pick.
        let keys = SkillLibrary.defaultInstallAgentKeys(saved: ["cursor"], lastCLIPick: ["claude-code"], among: agents)
        #expect(keys == ["claude-code"])
    }

    @Test func everyAgentWhenNothingWasPicked() {
        let keys = SkillLibrary.defaultInstallAgentKeys(saved: [], lastCLIPick: [], among: agents)
        #expect(keys == Set(agents.map(\.key)))
    }

    @Test func agentsSharingAFolderArePickedTogether() {
        #expect(SkillLibrary.withFolderMates(["zed"], among: agents) == ["codex", "zed"])
        #expect(SkillLibrary.defaultInstallAgentKeys(saved: ["codex"], lastCLIPick: [], among: agents) == ["codex", "zed"])
    }

    @Test func agentsWithoutAGlobalFolderShareNothing() {
        let otherProjectOnly = AgentDefinition(key: "promptscript", displayName: "PromptScript", globalSkillsPath: nil, homepage: nil)
        #expect(SkillLibrary.withFolderMates(["eve"], among: agents + [otherProjectOnly]) == ["eve"])
    }
}
