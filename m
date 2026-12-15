Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75827606A32E
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 08:04:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Y4f78t2H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 298B91124B1;
	Wed, 16 Dec 2026 08:04:49 +0000 (UTC)
Received: from PH0PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11011036.outbound.protection.outlook.com [40.107.208.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 01E5510E1DA
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 19:27:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Qjy2blBtIYxQZLFV3rK1jft4lappgxOk1wVgPExKGkfwZF5yat4oMsBfrKQYuX/KgaCzsB9npfZnxHV/2URoVSTMR/f5jXpG5cCjeDjv7xbhiW/YkSbTc8AV77v/QRAWqtW8J1JaRgDqQ9UDj1iZh7eVJV/Q3AnoeHL7YpYAizi3XO3rbroDh9HQSUAl/TAKrwQTNm/gXP41wLg3cDM21FbCo4MC8z+8/M4KVNawOUkFnQgnTmrkRdz6/d8Hn1YefBq6mme8r3wgVOixAP5a05Ndipuqv+0HxzSjE1WJh4SvUN6Z+DECZYap6xdFXh7ZnUFKSfB0btZo/AcTPB6bCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zTFPGBQrhKVtrKXafETZYi+C3bd35WDCwezNh6FpJ7o=;
 b=VQ035zqccvmHEncounCRq9Eg87zQAkfbTL0KthymD4p17QCmJ8vhXm3jZkaOq2N7t2S2EYVggyTVb8zh39h040mUMNJcywN4i7mvCzYQTHlok12agupswwbntMcn40LVOglVZZvE9VCWvfCMot8H09KM/kGKobX9ZczORotVRWv8F9R9W2qk1O4PEavfwi+lg8mOpYHsyYLHbMmeLnrwE8HUfGMXhEglEKq/PQnlc9uKYPmw5SeXO0PRhhlO0g/IIvGcSYpr5hISw+zrZX34gXUHOYUh6DkOlLyQBIMxk6KHEUhIX21vvE7Trf6FFYVjCbEey9qS51+clOEwr72A/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zTFPGBQrhKVtrKXafETZYi+C3bd35WDCwezNh6FpJ7o=;
 b=Y4f78t2HzGz0Jv/H0Ekps+FuoEq0NcUKoUQ3bf0wB1N9GYm8EQqXavJm6f8khK1tTyed9rRGDRXxLnzch6hhL5yxiIyy6gcbTt8sZLNIX5UAWU+T1oyoHSJmeaWylFtUS5B76/sBFG9qR7Ggha5WO5KmWqGxMEauzpaWOfi3UaU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from MN6PR12MB8567.namprd12.prod.outlook.com (2603:10b6:208:478::12)
 by PH8PR12MB6843.namprd12.prod.outlook.com (2603:10b6:510:1ca::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 19:26:58 +0000
Received: from MN6PR12MB8567.namprd12.prod.outlook.com
 ([fe80::5875:b3ab:e23d:e146]) by MN6PR12MB8567.namprd12.prod.outlook.com
 ([fe80::5875:b3ab:e23d:e146%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 19:26:58 +0000
Message-ID: <b3e96da1-0276-4f9b-8d15-830dbc4ac535@amd.com>
Date: Tue, 15 Dec 2026 14:26:56 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH i-g-t 5/7] tests/amdgpu: add PC sampling session and
 host-trap tests
To: Jesse Zhang <Jesse.Zhang@amd.com>, igt-dev@lists.freedesktop.org
Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian Koenig <christian.koenig@amd.com>, James.Zhu@amd.com
References: <20261214092029.1179937-1-Jesse.Zhang@amd.com>
 <20261214092029.1179937-5-Jesse.Zhang@amd.com>
Content-Language: en-US
From: James Zhu <jamesz@amd.com>
Organization: AMD RTG
In-Reply-To: <20261214092029.1179937-5-Jesse.Zhang@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQ1P288CA0021.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:9e::27) To MN6PR12MB8567.namprd12.prod.outlook.com
 (2603:10b6:208:478::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN6PR12MB8567:EE_|PH8PR12MB6843:EE_
X-MS-Office365-Filtering-Correlation-Id: 811dcb07-53be-4372-9a6c-08df5ae16282
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|6133799003|261022075727099003|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261021133027099003|261022113327099003|261026135527099003|261022115727099003|261026130827099003|261026121527099003|261021130227099003|3023799007|261021135927099003|22082099003|18002099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: mY3nsYLm7bBk26N98oJBLbt/YlK+BHE0ov8LefG3MdRxQhePZpnuQ7NHncfDstj7zzqxbFCFRzZ4eYjoCWbHHUZXL++ccsSp8IYbnp4ibLv0EbjRL3ShE/ZA7WtfpOcioG6/S9GnywHhPP3pssriYj/RgbrxHdUsKwaMrnQdrt99RIffFY6sjL9k5NvHlH6Tynkcmh7Jhc4LykxTIivoxSkATexJrMnY3cte3r8B4PMbKLiVv0Iofi7Lk1L+rs1qGmhNpwQcuiR64itKtJtwyNSKPvSbqlyGIC0WkiZJMDFqRXZTQMrATfabZFQWA6Kbuz90Andzu5cK82lDwj4941jivFzyx95QYuclMipKHI6sC8G000AaccHHPdSDKd+lzMe2AFwTgS1bQhvO7/z26/P4Y2VcSYpL510pUveSLRyMDSdT7ggsn5K5RhkOPg4qXCPfBIpy3g4kZZTfJr9mphJBeBJkRAgTKS8bv8Q6aVr3cTZgnWpeBiqF2Tr5Ff7RIDET9aZHr7wnF4eTrB0yG44I8fGAKMvlCjIMwXTgHBtXFmlMh6LNds/3OnPT4gVP+kddw+GODk0eTSS9TCn1KnRBAFrf5NJfHMnXk3ngSmbXnceMlic43Y9z6ufE+SOeu7CqJlhU5CUq6pK2peIuTiXT0wFu6h+6tdNHLfx739A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN6PR12MB8567.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(6133799003)(261022075727099003)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261021133027099003)(261022113327099003)(261026135527099003)(261022115727099003)(261026130827099003)(261026121527099003)(261021130227099003)(3023799007)(261021135927099003)(22082099003)(18002099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?a2VVbWl4RHFmcGRyemJmVUVTa3ZGRUkrdjlTMmZzcHY1RlR6ZlFtSWxxeWRn?=
 =?utf-8?B?VUlEcnVOMktoQzZsL0U5b05LRmdrUjZhanJlZkNobmZWOTA1REtuTTFQZDQ0?=
 =?utf-8?B?RjhZNll4ZXJ3dkNuTjRoWDVEeFZrRWNwYkRMeU1iVk5OR3lFc2tzT3plZSt5?=
 =?utf-8?B?VnRyYm95M1N2alJUSU4zSU5MY1U3WWVkaE9UMXcrR2dOcUtPVGcveG54QkN4?=
 =?utf-8?B?VVBURVV4bkFyVmlERWFkNlBQaHl1TDF5TUlqaDQxTmVsdHBUakxjNEhnZ1dT?=
 =?utf-8?B?cmhlQTYwb05hNEFPSnFvTTZ2TUxsVVNnOVRXb1BhTGUrYmtwekFKbXBhNDJL?=
 =?utf-8?B?M3ZOZnFzbUFBcDJBWXBXbGVIMkIxTzFMYStTZUxXdWtEd0tBZTB5UDJVU2ZY?=
 =?utf-8?B?ODIyNHdMNWZROHFTWkllYlFicDZJQzdWNDU5NXROOGFpRFE4eWwvR2hzeFNv?=
 =?utf-8?B?YWFUNkNFaE9kQzVrbHBzeTBFTWVHWlFrRmRVTGt1eUhJaWxHbWNWK3luR201?=
 =?utf-8?B?U3Zpd0ZucmJJVDFIWWtqUzBySVRYQ21VUE5Ja3hHSWpha042aVcxQkdndU5C?=
 =?utf-8?B?WTlUNGZ0L09xeUZ1WmlYcFo3N2FFTjRoNUFzRkFjbno1OHdoeVExL3NMaGFV?=
 =?utf-8?B?NU9mTnVjMy9XdlVZZ0FiWEV0ZWlxVGNVS1JSZHZRMDRPam1UdjhVVXpoYkJN?=
 =?utf-8?B?Ly9tbDVHd2R2eU5mOFZzcnR1ZXE5a2NFbVA4dDdtdmJDaXNFMkxsUVN1bC92?=
 =?utf-8?B?dE52N1AxV3JhVUd1NjFwRDNlNTZMcTJmRjh6L09ldnlSb2c5UThUd2pmWFRM?=
 =?utf-8?B?NU5FYnBFSk43bXI2NFc0eUxSWlE4Vjg4enVHeHhUTDJzK3BQK3JXdXd4bFB4?=
 =?utf-8?B?Q1dzSGJhL0FsRmt3ZUEwc2VldUhUU1Y3N0Q2VFdlWHQrK2dzZ1R6VkV5TUQz?=
 =?utf-8?B?RDZVWmVpNEs0U2VBT2tpQkhiQ3dtWFp6dG5SUHA0V0NGUm4wRGpFRVdhM0ow?=
 =?utf-8?B?MGx6ZEFwSldPeWJJYk9yNUpjbnNHTlNEZ2Vla3lYUnVTWkhQTklTYXZJcG5C?=
 =?utf-8?B?emhMUnJFdmJoelhyMnBENXFxOC9xcGc2NXhjVldSWG5GLy9FYzNCZVl2LzU2?=
 =?utf-8?B?REhyeU9uQTlGWTI3dHBnZEN3bUlyNWNVNUdTMnNMQU5ETDZQRWx6VUlzdis0?=
 =?utf-8?B?MEVmbWc5MmkybGRLMlM0bDB1UVdTY2Raa09RbVdPazBrOEJpeUs0REg2aDEx?=
 =?utf-8?B?OUQzVFU5QkU1YmV0YUl1WEdkVUNKYlp0NGsrWXV6NDMrcmJEdEpvVmdZdUZp?=
 =?utf-8?B?OWlMZUZLQTJQNEtqOFo1UXdHMGVXR0xXZzlQVUF3cmg1c2lHSktNbkFBbTZ3?=
 =?utf-8?B?WWhLcnUyLzVrTm1CaTNPK3UvdWVEM0Z0dExkQ0VSS0lkckdGTVhTWVUybnVU?=
 =?utf-8?B?ODhKcjEvSVYyZGYzZ0dSc29lYWpZM01FZk5SUHI1cXdoQWtnVVZxRGJvd1JX?=
 =?utf-8?B?R3Vzc2FBemtvb1YzNjIzb3I0bGY1N3J4NDhoUGNObHU4UFBtYnViQkV3ME12?=
 =?utf-8?B?U0QwZHN4TWdUNm5hWUErVjZ5ZUFCM1ZYUS9mUmN3aG5CMVNES0hsZUQ1L3RQ?=
 =?utf-8?B?UENxUW40Uy9zdk04WVMrR1J5WXRZa3Q4T0s4REUrQW9YWVFLdDB0TFFzcnl0?=
 =?utf-8?B?eEVVYVIxVkR0eWNjc1lTZDVMZExVYjRkU2NmczNZTjNPWnlvbnM2RXJ0a2pr?=
 =?utf-8?B?N3YyMGRYZUNPZDFLSkxXc2dYU0hYTU04WlcrYjRhOU44RHNReXBtcUhxYU5q?=
 =?utf-8?B?UVBvRFMwQlNTMHJGSzhycVNMd1VBUzdnYVA5OTFpdFRmdmh1VEFZenJoZGsr?=
 =?utf-8?B?eFV4d0hQaFpaS2dwRWRSeUlGQi9aZUtzSklFYS9mQnpmL20rYlo5eVcvS1Q0?=
 =?utf-8?B?V2t6WU1LbzVha254aE52Zkx4YlpKeDNSTUl3MEszdVFEMlZVVWFTYnRqdWoz?=
 =?utf-8?B?andiQzduQkhBekV2UGxacVNqZUt6UUc5MnlwanJOQmJvQTdRcUYwSUlEem1o?=
 =?utf-8?B?VWs4NnQwY2p2M25kNk5od2U1TGV5WjFNWk0zODI3RThIKzdFT0FFYm9sbmll?=
 =?utf-8?B?VVdDaGdKbkdadXF1ZXBVZ20vajR4by9VUFZBcENFZmlsWS9zUGVURDNLa0g3?=
 =?utf-8?B?bkdtR1p1R3cyMXo4eDdyK2NocDgrQyszQWlvMFR2anQ1WG9xRmdmS1prYzBQ?=
 =?utf-8?B?SktBK2R5aUprMWlPK1NQZDBEd0kzOEdBUVhQM0wrckp1cWd3WC9NYzhOa0N0?=
 =?utf-8?Q?zGaZvw/FZJpiUYJhtG?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 811dcb07-53be-4372-9a6c-08df5ae16282
X-MS-Exchange-CrossTenant-AuthSource: MN6PR12MB8567.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:26:57.8680 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CodOuWiI15IvEt6abzjCX5rW4Ex/D/ahgUYSJHXUiRkDNA6Ggmmg0F9ZiyyH2Qcj
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6843
X-Mailman-Approved-At: Wed, 16 Dec 2026 08:00:43 +0000
X-BeenThere: igt-dev@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Development mailing list for IGT GPU Tools
 <igt-dev.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/igt-dev>
List-Post: <mailto:igt-dev@lists.freedesktop.org>
List-Help: <mailto:igt-dev-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/igt-dev>,
 <mailto:igt-dev-request@lists.freedesktop.org?subject=subscribe>
Sender: "igt-dev" <igt-dev-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 2026-12-14 04:19, Jesse Zhang wrote:
> Check sampling capabilities, session transitions, file sharing and
> cleanup. Use a compute user queue and L2 trap handler on GFX11 and
[JZ]Remove GFX11 support
> GFX12.0 to validate shader PCs and verify that stopping sampling stops
> writes to the buffer.
>
> Cc: James Zhu <James.Zhu@amd.com>
> Cc: Vitaly Prosyak <vitaly.prosyak@amd.com>
> Cc: Alex Deucher <alexander.deucher@amd.com>
> Cc: Christian Koenig <christian.koenig@amd.com>
> Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
> ---
>   lib/amdgpu/shaders/amd_shader_store.h |  87 ++++++
>   tests/amdgpu/amd_pcs.c                | 398 ++++++++++++++++++++++++++
>   tests/amdgpu/meson.build              |   3 +
>   3 files changed, 488 insertions(+)
>   create mode 100644 tests/amdgpu/amd_pcs.c
>
> diff --git a/lib/amdgpu/shaders/amd_shader_store.h b/lib/amdgpu/shaders/amd_shader_store.h
> index ed15ae292..cd73b90eb 100644
> --- a/lib/amdgpu/shaders/amd_shader_store.h
> +++ b/lib/amdgpu/shaders/amd_shader_store.h
> @@ -1698,5 +1698,92 @@ static const char TrapHandlerIsaProof[] =
>   	"	.endif\n"
>   	"	v_mov_b32 v2, ttmp2\n");
>   
> +/* Finite wave32 workload with a known PC range for host-trap sampling. */
> +static const char PcsWorkloadIsa[] = SHADER_START R"(
> +        s_movk_i32 s0, 32000
> +loop:
> +        s_sub_u32 s0, s0, 1
> +        s_cmp_lg_u32 s0, 0
> +        s_cbranch_scc1 loop
> +        s_endpgm
> +)";
> +
> +/*
> + * Second-level host-trap handler for GFX11 and GFX12.0. Lane zero reserves
> + * a slot using TMA[0] and writes the interrupted PC at TMA + 8 + slot * 8.
> + * Preserve its vector registers, EXEC and the first-level saved wave state.
> + */
> +static const char PcsHostTrapIsa[] = SHADER_START R"(
> +trap_entry:
> +.if .amdgcn.gfx_generation_number == 11
> +        s_getreg_b32 ttmp2, hwreg(HW_REG_TRAPSTS, 16, 1)
> +.else
> +        s_getreg_b32 ttmp2, hwreg(HW_REG_EXCP_FLAG_PRIV, 7, 1)
> +.endif
> +        s_cmp_eq_u32 ttmp2, 0
> +        s_cbranch_scc1 return_pc
> +        s_mov_b32 ttmp2, exec_lo
> +        s_mov_b32 exec_lo, 1
> +        v_readlane_b32 ttmp4, v0, 0
> +        v_readlane_b32 ttmp5, v1, 0
> +        v_mov_b32 v0, 0
> +        v_mov_b32 v1, 1
> +.if .amdgcn.gfx_generation_number == 11
> +        global_atomic_add_u32 v0, v0, v1, ttmp[14:15] glc slc
> +        s_waitcnt vmcnt(0)
> +.else
> +        global_atomic_add_u32 v0, v0, v1, ttmp[14:15] scope:SCOPE_SYS th:TH_ATOMIC_RETURN
> +        s_wait_loadcnt 0
> +.endif
> +        v_readlane_b32 ttmp3, v0, 0
> +        s_cmp_ge_u32 ttmp3, 256
> +        s_cbranch_scc1 restore
> +        v_lshlrev_b32 v0, 3, v0
> +        v_mov_b32 v1, ttmp0
> +.if .amdgcn.gfx_generation_number == 11
> +        global_store_b32 v0, v1, ttmp[14:15] offset:8 slc
> +.else
> +        global_store_b32 v0, v1, ttmp[14:15] offset:8 scope:SCOPE_SYS
> +.endif
> +        s_and_b32 ttmp3, ttmp1, 0xffff
> +        v_mov_b32 v1, ttmp3
> +.if .amdgcn.gfx_generation_number == 11
> +        global_store_b32 v0, v1, ttmp[14:15] offset:12 slc
> +        s_waitcnt_vscnt null, 0
> +.else
> +        global_store_b32 v0, v1, ttmp[14:15] offset:12 scope:SCOPE_SYS
> +        s_wait_storecnt 0
> +.endif
> +restore:
> +        v_writelane_b32 v0, ttmp4, 0
> +        v_writelane_b32 v1, ttmp5, 0
> +        s_mov_b32 exec_lo, ttmp2
> +.if .amdgcn.gfx_generation_number == 11
> +        s_setreg_imm32_b32 hwreg(HW_REG_TRAPSTS, 16, 1), 0
> +.else
> +        s_setreg_imm32_b32 hwreg(HW_REG_EXCP_FLAG_PRIV, 7, 1), 0
> +.endif
> +return_pc:
> +.if .amdgcn.gfx_generation_number == 12
> +        s_bfe_u32 ttmp2, ttmp1, (26 | (2 << 16))
> +.endif
> +        s_and_b32 ttmp1, ttmp1, 0xffff
> +        s_and_b64 exec, exec, exec
> +        s_and_b64 vcc, vcc, vcc
> +.if .amdgcn.gfx_generation_number == 11
> +        s_setreg_b32 hwreg(HW_REG_STATUS), ttmp12
> +.else
> +        s_lshr_b32 ttmp3, ttmp12, 9
> +        s_setreg_b32 hwreg(HW_REG_STATE_PRIV, 9, 1), ttmp3
> +        s_setreg_b32 hwreg(26, 0, 2), ttmp2
> +.endif
> +        s_rfe_b64 ttmp[0:1]
> +.if .amdgcn.gfx_generation_number == 11
> +        // Pad the handler for instruction prefetch, as in ROCr.
> +        .rept (256 - ((. - trap_entry) % 64)) / 4
> +        s_code_end
> +        .endr
> +.endif
> +)";
>   
>   #endif
> diff --git a/tests/amdgpu/amd_pcs.c b/tests/amdgpu/amd_pcs.c
> new file mode 100644
> index 000000000..421dcc5a9
> --- /dev/null
> +++ b/tests/amdgpu/amd_pcs.c
> @@ -0,0 +1,398 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright 2026 Advanced Micro Devices, Inc.
> + */
> +
> +#include <amdgpu_drm.h>
> +#include <amdgpu.h>
> +
> +#include "igt.h"
> +#include "lib/amdgpu/amd_PM4.h"
> +#include "lib/amdgpu/amd_registers.h"
> +#include "lib/amdgpu/amd_userq.h"
> +#include "lib/amdgpu/compute_utils/amd_dispatch_helpers.h"
> +#include "lib/amdgpu/shaders/amd_shader_store.h"
> +#ifdef AMDGPU_LLVM_ENABLED
> +#include "lib/amdgpu/shaders/amd_llvm_asm.h"
> +#else
> +#include "lib/amdgpu/shaders/amd_llvm_asm_stub.h"
> +#endif
> +
> +IGT_TEST_DESCRIPTION("Verify AMDGPU PC sampling capabilities and host-trap sampling on compute user queues.");
> +
> +static void test_capabilities(amdgpu_device_handle dev,
> +			      const struct drm_amdgpu_pcs_sample_info *formats, uint32_t count)
> +{
> +	struct drm_amdgpu_pcs_sample_info entry;
> +	uint32_t returned;
> +
> +	for (uint32_t i = 0; i < count; i++) {
> +		igt_assert(formats[i].interval_min > 0);
> +		igt_assert(formats[i].interval_min <= formats[i].interval_max);
> +		igt_assert_eq_u64(formats[i].interval, 0);
> +	}
> +
> +	if (count > 1) {
> +		igt_assert_eq(amdgpu_pc_sampling_query_capabilities(dev, &entry, 1,
> +			      AMDGPU_PCS_QUERY_TYPE_FULL, &returned, NULL), -ENOSPC);
> +		igt_assert_eq_u32(returned, count);
> +	}
> +
> +	igt_assert_eq(amdgpu_pc_sampling_query_capabilities(dev, NULL, 0, UINT32_MAX,
> +							    &returned, NULL), -EINVAL);
> +}
> +
> +static void test_lifecycle(amdgpu_device_handle dev, struct drm_amdgpu_pcs_sample_info info)
> +{
> +	struct drm_amdgpu_profiler_args args = {
> +		.op = AMDGPU_PROFILER_OP_PCS,
> +		.pcs.op = AMDGPU_PCS_OP_DESTROY,
> +	};
> +	uint32_t id;
> +	int ret;
> +
> +	info.interval = info.interval_min - 1;
> +	igt_assert_eq(amdgpu_pc_sampling_create(dev, &info, &id), -EINVAL);
> +	info.interval = info.interval_min;
> +	ret = amdgpu_pc_sampling_create(dev, &info, &id);
> +	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
> +	igt_assert_eq(ret, 0);
> +	igt_assert(id);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, id), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, id), -EALREADY);
> +
> +	/* The libdrm destroy helper stops an active session first. */
> +	args.pcs.trace_id = id;
> +	igt_assert_eq(drmCommandWriteRead(amdgpu_device_get_fd(dev), DRM_AMDGPU_PROFILER,
> +					  &args, sizeof(args)), -EBUSY);
> +	igt_assert_eq(amdgpu_pc_sampling_stop(dev, id), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_stop(dev, id), -EALREADY);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, id), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_destroy(dev, id), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, id), -EINVAL);
> +}
> +
> +static void test_sharing(amdgpu_device_handle owner, amdgpu_device_handle peer,
> +			 struct drm_amdgpu_pcs_sample_info info)
> +{
> +	struct drm_amdgpu_pcs_sample_info conflict;
> +	uint32_t first, second;
> +	int ret;
> +
> +	igt_require(info.interval_min <= info.interval_max / 2);
> +	info.interval = info.interval_min;
> +	ret = amdgpu_pc_sampling_create(owner, &info, &first);
> +	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
> +	igt_assert_eq(ret, 0);
> +	igt_assert_eq(amdgpu_pc_sampling_start(peer, first), -EINVAL);
> +
> +	conflict = info;
> +	conflict.interval *= 2;
> +	igt_assert_eq(amdgpu_pc_sampling_create(peer, &conflict, &second), -EEXIST);
> +	igt_assert_eq_u64(conflict.interval, info.interval);
> +	igt_assert_eq_u32(conflict.method, info.method);
> +	igt_assert_eq_u32(conflict.type, info.type);
> +
> +	igt_assert_eq(amdgpu_pc_sampling_create(peer, &info, &second), 0);
> +	igt_assert_neq_u32(first, second);
> +	igt_assert_eq(amdgpu_pc_sampling_start(owner, first), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_start(peer, second), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_destroy(owner, first), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_stop(peer, second), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_destroy(peer, second), 0);
> +}
> +
> +static amdgpu_device_handle open_client(int fd)
> +{
> +	amdgpu_device_handle dev;
> +	uint32_t major, minor;
> +	int client = drm_reopen_driver(fd);
> +	int ret;
> +
> +	ret = amdgpu_device_initialize2(client, false, &major, &minor, &dev);
> +	close(client);
> +	igt_assert_eq(ret, 0);
> +	return dev;
> +}
> +
> +static uint32_t current_formats(amdgpu_device_handle dev,
> +				struct drm_amdgpu_pcs_sample_info *formats, uint32_t capacity)
> +{
> +	uint32_t count;
> +
> +	igt_assert_eq(amdgpu_pc_sampling_query_capabilities(dev, formats, capacity, 0,
> +							    &count, NULL), 0);
> +	igt_assert(count > 0 && count <= capacity);
> +	return count;
> +}
> +
> +static void test_close_active_session(int fd, amdgpu_device_handle observer,
> +				      struct drm_amdgpu_pcs_sample_info info,
> +				      struct drm_amdgpu_pcs_sample_info *formats, uint32_t capacity)
> +{
> +	uint32_t id, count;
> +
> +	igt_require(info.interval_min <= info.interval_max / 2);
> +	count = current_formats(observer, formats, capacity);
> +	for (uint32_t i = 0; i < count; i++)
> +		igt_require_f(!formats[i].interval, "Partition already has a sampling session\n");
> +
> +	info.interval = info.interval_min;
> +	igt_fork(child, 1) {
> +		amdgpu_device_handle a = open_client(fd), b = open_client(fd);
> +		uint32_t first, second;
> +
> +		igt_assert_eq(amdgpu_pc_sampling_create(a, &info, &first), 0);
> +		igt_assert_eq(amdgpu_pc_sampling_create(b, &info, &second), 0);
> +		igt_assert_eq(amdgpu_pc_sampling_start(a, first), 0);
> +		igt_assert_eq(amdgpu_pc_sampling_start(b, second), 0);
> +		igt_assert_eq(amdgpu_device_deinitialize(a), 0);
> +
> +		igt_assert_eq(amdgpu_pc_sampling_start(b, second), -EALREADY);
> +		igt_assert_eq_u32(current_formats(b, formats, capacity), 1);
> +		igt_assert_eq_u32(formats[0].method, info.method);
> +		igt_assert_eq_u32(formats[0].type, info.type);
> +		igt_assert_eq_u64(formats[0].interval, info.interval);
> +		/* Process exit closes B's last file reference with its session started. */
> +	}
> +	igt_waitchildren();
> +
> +	count = current_formats(observer, formats, capacity);
> +	igt_assert_eq_u32(count, capacity);
> +	for (uint32_t i = 0; i < count; i++)
> +		igt_assert_eq_u64(formats[i].interval, 0);
> +
> +	info.interval *= 2;
> +	igt_assert_eq(amdgpu_pc_sampling_create(observer, &info, &id), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_start(observer, id), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_destroy(observer, id), 0);
> +}
> +
> +/* One compute user queue mapping holds the IB, shader, L2 TBA and L2 TMA. */
> +enum {
> +	PCS_SHADER_OFFSET = 2048,
> +	PCS_TBA_OFFSET = 4096,
> +	PCS_TMA_OFFSET = 8192,
> +	PCS_BO_SIZE = 12288,
> +};
> +
> +struct hosttrap_samples {
> +	uint32_t count;
> +	uint32_t pad;
> +	uint64_t pc[256];
> +};
> +
> +_Static_assert(offsetof(struct hosttrap_samples, pc) == 8, "L2 handler PC array offset");
> +_Static_assert(PCS_TMA_OFFSET + sizeof(struct hosttrap_samples) <= PCS_BO_SIZE, "TMA size");
> +
> +struct hosttrap_test {
> +	struct amdgpu_userq queue;
> +	amdgpu_device_handle peer;
> +	uint32_t id, peer_id;
> +	bool queue_ready, installed;
> +};
> +
> +static void submit_pcs_work(amdgpu_device_handle dev, struct amdgpu_userq *q)
> +{
> +	struct timespec now;
> +
> +	igt_assert_eq(clock_gettime(CLOCK_MONOTONIC, &now), 0);
> +	q->ring_context->time_out = (now.tv_sec + 5ULL) * NSEC_PER_SEC + now.tv_nsec;
> +	amdgpu_userq_cmd_submit(dev, q);
> +}
> +
> +static size_t prepare_hosttrap_work(amdgpu_device_handle dev, const struct amdgpu_ip_block_version *ip,
> +				    struct hosttrap_test *t, const char *mcpu, unsigned int version)
> +{
> +	struct amdgpu_userq *q = &t->queue;
> +	union drm_amdgpu_vm trap = { .in.op = AMDGPU_VM_OP_SET_L2_TRAP };
> +	struct amdgpu_cmd_base *cmd;
> +	size_t shader_size, handler_size;
> +
> +	amdgpu_userq_init(dev, q, ip, AMD_IP_COMPUTE, PCS_BO_SIZE);
> +	t->queue_ready = true;
> +	amdgpu_userq_cmd_begin(q);
> +	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsWorkloadIsa,
> +					   (uint8_t *)q->cmd_ptr + PCS_SHADER_OFFSET,
> +					   PCS_TBA_OFFSET - PCS_SHADER_OFFSET, &shader_size), 0);
> +	igt_assert_eq(amdgpu_llvm_assemble(mcpu, PcsHostTrapIsa,
> +					   (uint8_t *)q->cmd_ptr + PCS_TBA_OFFSET,
> +					   PCS_TMA_OFFSET - PCS_TBA_OFFSET, &handler_size), 0);
> +	trap.in.l2trap.tba_va = q->cmd_mc + PCS_TBA_OFFSET;
> +	trap.in.l2trap.tba_sz = handler_size;
> +	trap.in.l2trap.tma_va = q->cmd_mc + PCS_TMA_OFFSET;
> +	trap.in.l2trap.tma_sz = sizeof(struct hosttrap_samples);
> +	igt_assert_eq(drmIoctl(amdgpu_device_get_fd(dev), DRM_IOCTL_AMDGPU_VM, &trap), 0);
> +	t->installed = true;
> +
> +	cmd = q->base_cmd;
> +	amdgpu_dispatch_init(AMD_IP_COMPUTE, cmd, version);
> +	amdgpu_dispatch_write_cumask(cmd, version);
> +	amdgpu_dispatch_write2hw(cmd, q->cmd_mc + PCS_SHADER_OFFSET, version,
> +				 BACKEND_SE_GC_SHADER_EXEC_SUCCESS);
> +	amdgpu_userq_compute_set_sh_reg(cmd, SH_REG(mmCOMPUTE_NUM_THREAD_X),
> +					(uint32_t[]){ 32, 1, 1 }, 3);
> +	amdgpu_userq_dispatch_direct(cmd, 1024, 1, 1, 0x8001); /* wave32 */
> +	cmd->emit(cmd, PACKET3_COMPUTE(PACKET3_EVENT_WRITE, 0));
> +	cmd->emit(cmd, 7 | (4 << 8)); /* CS_PARTIAL_FLUSH, event index 4 */
> +	cmd->emit_aligned(cmd, 7, GFX_COMPUTE_NOP);
> +	igt_assert(cmd->cdw * sizeof(uint32_t) <= PCS_SHADER_OFFSET);
> +	return shader_size;
> +}
> +
> +static void test_hosttrap_samples(int fd, amdgpu_device_handle dev, uint32_t major, uint32_t minor,
> +				  struct drm_amdgpu_pcs_sample_info info, struct hosttrap_test *t)
> +{
> +	struct drm_amdgpu_info_hw_ip gfx;
> +	struct amdgpu_gpu_info gpu;
> +	const struct amdgpu_ip_block_version *ip;
> +	struct amdgpu_userq *q = &t->queue;
> +	const volatile struct hosttrap_samples *samples;
> +	struct timespec start;
> +	uint64_t shader;
> +	size_t shader_size;
> +	char mcpu[32];
> +	uint32_t count, gc;
> +	int ret;
> +
> +	igt_assert_eq(amdgpu_query_hw_ip_info(dev, AMD_IP_COMPUTE, 0, &gfx), 0);
> +	gc = gfx.ip_discovery_version; /* major:minor:revision, eight bits each */
> +	igt_require_f((gc >> 16) == 11 || (gc >> 8) == 0x0c00,
> +		      "Host-trap test shader supports GFX11 and GFX12.0\n");
> +	igt_assert_eq(amdgpu_query_gpu_info(dev, &gpu), 0);
> +	igt_assert_eq(setup_amdgpu_ip_blocks(major, minor, &gpu, dev), 0);
> +	ip = amdgpu_userq_ip_require(dev, AMD_IP_COMPUTE);
> +	igt_require(ip);
> +	igt_require_f(amdgpu_llvm_asm_init() == 0, "LLVM assembler unavailable\n");
> +	amdgpu_format_mcpu(gc >> 16, (gc >> 8) & 0xff, gc & 0xff, mcpu, sizeof(mcpu));
> +
> +	info.interval = info.interval_min;
> +	ret = amdgpu_pc_sampling_create(dev, &info, &t->id);
> +	igt_require_f(ret != -EEXIST, "Another client has selected a different interval\n");
> +	igt_assert_eq(ret, 0);
> +	t->peer = open_client(fd);
> +	igt_assert_eq(amdgpu_pc_sampling_create(t->peer, &info, &t->peer_id), 0);
> +
> +	shader_size = prepare_hosttrap_work(dev, ip, t, mcpu, gc >> 16);
> +	shader = q->cmd_mc + PCS_SHADER_OFFSET;
> +	samples = (const void *)((uint8_t *)q->cmd_ptr + PCS_TMA_OFFSET);
> +	igt_assert_eq(amdgpu_pc_sampling_start(dev, t->id), 0);
> +	igt_gettime(&start);
> +	do {
> +		submit_pcs_work(dev, q);
> +	} while (!samples->count && igt_nsec_elapsed(&start) < NSEC_PER_SEC);
> +	igt_assert_eq(amdgpu_pc_sampling_start(t->peer, t->peer_id), 0);
> +	igt_assert_eq(amdgpu_pc_sampling_stop(dev, t->id), 0);
> +
> +	count = samples->count;
> +	igt_assert_f(count, "No host-trap PC recorded for shader at %#" PRIx64 "\n", shader);
> +	igt_info("Host traps=%u, first PC=%#" PRIx64 ", shader=[%#" PRIx64 ", %#" PRIx64 ")\n",
> +		 count, samples->pc[0], shader, shader + shader_size);
> +	for (uint32_t i = 0; i < count && i < ARRAY_SIZE(samples->pc); i++) {
> +		uint64_t pc = samples->pc[i];
> +
> +		igt_assert_f(pc >= shader && pc < shader + shader_size && !(pc & 3),
> +			     "Sample %u has PC %#" PRIx64 " outside the shader instructions\n", i, pc);
> +	}
> +
> +	/* Keep dispatching across multiple 16-slot sweeps at the GFX12.0 minimum interval. */
> +	igt_gettime(&start);
> +	do {
> +		submit_pcs_work(dev, q);
> +	} while (igt_nsec_elapsed(&start) < 100 * NSEC_PER_MSEC);
> +	igt_assert_eq_u32(samples->count, count);
> +	igt_assert_eq(amdgpu_pc_sampling_stop(t->peer, t->peer_id), 0);
> +}
> +
> +int igt_main()
> +{
> +	struct drm_amdgpu_pcs_sample_info *formats, *hosttrap = NULL;
> +	amdgpu_device_handle dev, peer;
> +	uint32_t count, returned, version, major, minor;
> +	int fd, ret;
> +	static struct hosttrap_test samples;
> +
> +	igt_fixture() {
> +		fd = drm_open_driver_render(DRIVER_AMDGPU);
> +		igt_assert_eq(amdgpu_device_initialize2(fd, false, &major, &minor, &dev), 0);
> +		ret = amdgpu_profiler_version(dev, &version);
> +		igt_require(ret != -EINVAL && ret != -ENOTTY);
> +		igt_assert_eq(ret, 0);
> +		igt_require(version >= 2);
> +
> +		ret = amdgpu_pc_sampling_query_capabilities(dev, NULL, 0, AMDGPU_PCS_QUERY_TYPE_FULL,
> +							    &count, NULL);
> +		igt_require_f(ret != -EOPNOTSUPP && ret != -ENODEV, "PC sampling unavailable\n");
> +		igt_assert_eq(ret, 0);
> +		igt_assert(count);
> +		formats = calloc(count, sizeof(*formats));
> +		igt_assert(formats);
> +		igt_assert_eq(amdgpu_pc_sampling_query_capabilities(dev, formats, count,
> +			      AMDGPU_PCS_QUERY_TYPE_FULL, &returned, NULL), 0);
> +		igt_assert_eq_u32(returned, count);
> +		for (uint32_t i = 0; i < count; i++)
> +			if (formats[i].method == AMDGPU_PCS_METHOD_HOSTTRAP &&
> +			    formats[i].type == AMDGPU_PCS_TYPE_TIME_US)
> +				hosttrap = &formats[i];
> +	}
> +
> +	igt_describe("Enumerate the full set of sampling formats and check query bounds.");
> +	igt_subtest("capabilities")
> +		test_capabilities(dev, formats, count);
> +
> +	igt_subtest_group() {
> +		igt_fixture() {
> +			igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
> +			peer = open_client(fd);
> +		}
> +
> +		igt_describe("Check host-trap session transitions and the raw destroy ioctl.");
> +		igt_subtest("session-lifecycle")
> +			test_lifecycle(peer, *hosttrap);
> +
> +		/* A fresh DRM file releases any session left by a failed lifecycle test. */
> +		igt_fixture() {
> +			amdgpu_device_deinitialize(peer);
> +			peer = open_client(fd);
> +		}
> +
> +		igt_describe("Verify session ownership and interval sharing between independent DRM files.");
> +		igt_subtest("file-sharing")
> +			test_sharing(dev, peer, *hosttrap);
> +
> +		igt_fixture() {
> +			amdgpu_device_deinitialize(peer);
> +		}
> +	}
> +
> +	igt_describe("Close two active sampling clients and let another file use a different interval.");
> +	igt_subtest("close-active-session") {
> +		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
> +		test_close_active_session(fd, dev, *hosttrap, formats, count);
> +	}
> +
> +	igt_describe("Check sampled PCs against a running shader and stop recording while a peer samples.");
> +	igt_subtest("hosttrap-samples") {
> +		igt_require_f(hosttrap, "Host-trap sampling unavailable\n");
> +		test_hosttrap_samples(fd, dev, major, minor, *hosttrap, &samples);
> +	}
> +
> +	igt_fixture() {
> +		if (samples.peer_id)
> +			igt_assert_eq(amdgpu_pc_sampling_destroy(samples.peer, samples.peer_id), 0);
> +		if (samples.peer)
> +			amdgpu_device_deinitialize(samples.peer);
> +		if (samples.id)
> +			igt_assert_eq(amdgpu_pc_sampling_destroy(dev, samples.id), 0);
> +		if (samples.installed) {
> +			union drm_amdgpu_vm clear = { .in.op = AMDGPU_VM_OP_CLEAR_L2_TRAP };
> +
> +			igt_assert_eq(drmIoctl(fd, DRM_IOCTL_AMDGPU_VM, &clear), 0);
> +		}
> +		if (samples.queue_ready)
> +			amdgpu_userq_fini(dev, &samples.queue);
> +		free(formats);
> +		amdgpu_device_deinitialize(dev);
> +		drm_close_driver(fd);
> +	}
> +}
> diff --git a/tests/amdgpu/meson.build b/tests/amdgpu/meson.build
> index ff537e3d0..39ed98f8e 100644
> --- a/tests/amdgpu/meson.build
> +++ b/tests/amdgpu/meson.build
> @@ -78,6 +78,9 @@ if libdrm_amdgpu.found()
>   		if cc.has_function('amdgpu_profiler_set_pmc', prefix : '#include <amdgpu.h>', dependencies : libdrm_amdgpu)
>   			amdgpu_progs += [ 'amd_pmc' ]
>   		endif
> +		if cc.has_function('amdgpu_pc_sampling_create', prefix : '#include <amdgpu.h>', dependencies : libdrm_amdgpu)
> +			amdgpu_progs += [ 'amd_pcs' ]
> +		endif
>   		if cc.has_header_symbol('amdgpu.h', 'amdgpu_modify_userqueue', dependencies : libdrm_amdgpu)
>   			amdgpu_progs += [ 'amd_userq_update',]
>   			amdgpu_progs += [ 'amd_evict',]
