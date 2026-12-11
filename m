Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62996606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 21:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F7ZWRy6C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1879A10E0E1;
	Fri, 11 Dec 2026 21:48:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2598010E3E0
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 21:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797025617; x=1828561617;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=y5WzVi/4+lhklrBdJtKNmo9Lo4GVULxTHvYUWk93qzU=;
 b=F7ZWRy6C3n5velsTPTKzQx8brbmu4dSuRgSf+ji96dqhaGyaDAuzBi2p
 jJqCFPyiWm6XFpRMYF1VaXsmXdNqcxhcRRPXslbZbX7fnadvPOb2JCSrw
 prZ4Bq9Fly6d+9HoeJO7GXfbxRspnG+fz7SWPPAkbSoQ99RHSIiX7cBJE
 C+FT9wWYrO0VbUDaN7mbLSn9XBfwtyx0iNzwWsUlm0di0n4WGyJFnFHs7
 VeF5fmG+QVgk7kmv7pZ2mlHKGGxhb3RhT6u3Zhllx//C6OmOIMVUpLS6u
 +FM75O+GuNhmPxTKXcSf/pmdGRGqOXFpnA+0g/h3BfVkRuaNYwb0CHNYs A==;
X-CSE-ConnectionGUID: N1tsstdGStOHSavfSBaq+w==
X-CSE-MsgGUID: UC6IuBd/TmO2tsZiAPXHKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5907537"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5907537"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:46:56 -0800
X-CSE-ConnectionGUID: +7gubshsRMe8KW43ZATywg==
X-CSE-MsgGUID: LpTgy6VISmmFJfJDeFs71w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16554554"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:46:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:46:56 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:46:56 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.34) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:46:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DpvaJ2/PR9YxsO1Kcs3uOikgHDRZoMChvDByS1fa0OrStcL7MnV2/1cfK78f45cYOQzEwJyoVmxrM/kwmcmbo/7pCY8XQah+Q+obIj9AQ/nKd286trCC4jH0i67HetY6nLikihOisEU0Ti+HnR7f7HEDneaoQgjMgzQmLDkR01PGnI9BI4F63wE+eivBJ3L6X2numOqQE5/+4xX0FO+x1xSfgxXFbY2nYTvP/Vk+lC4wCZ3JuRr5QXMhlP/zKIgrQafDxSSM0uRH0yZB8qDXHyOgOwYGN8Eor9HLTrrgeMoNFDIhOleI4bYSv4qxX2InYLd9/tUazWUd6H+fbsZt+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=y5WzVi/4+lhklrBdJtKNmo9Lo4GVULxTHvYUWk93qzU=;
 b=F9MnWtMpyqwQPK9H838JxKjIi0CSsXtIHPg4B+Hf/JPSfHyR1O5gLsMxnsYXCd5y0tJmiViVA3qJdb+kdEiAs+EiMiWxCGphItnmuMwOGccQV9fGoWxBv1a4DRCtfgKjOROepVnqD4WS8o6vBOojTmoN47HVM3/GNBJ4WoEy5q3FQ7mWlNMAiCS0hhKsu0lilUs7V145nhKWWYNLr3pu//hZ9vGK+6wDgCy9I+q5HiN1+nSQ1Glp/Oec3NYAoTXLdFUtvRWHf5x1FKfHpitP5XIBJPi4wqyKBEXm9led42ddt48gmo1T7FJYX7mEUTiIgRA6c7cE3pjWpK7vWyORGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by SJ0PR11MB6768.namprd11.prod.outlook.com (2603:10b6:a03:47f::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 11 Dec
 2026 21:46:49 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:46:49 +0000
Message-ID: <4dfb6ad1-4aac-4f54-b6f3-3bc6e840d724@intel.com>
Date: Fri, 11 Dec 2026 13:46:47 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/perf_pmu: Fix busy-double-start for GuC backend
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <igt-dev@lists.freedesktop.org>
References: <20261005233355.3452017-2-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261005233355.3452017-2-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR03CA0022.namprd03.prod.outlook.com
 (2603:10b6:a03:33a::27) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|SJ0PR11MB6768:EE_
X-MS-Office365-Filtering-Correlation-Id: 03ffd8af-5b60-4684-9323-08df57d042a5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|261022075727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|56012099006;
X-Microsoft-Antispam-Message-Info: MJ6hWAsqL+i8eBY9bu8mhjPUiBIfVmxWih2ZNHRs7Iek48BOYIcRAqS/rDfu3ehmXcx+os3S/tikYUqpKWYl8aw3Me8JvBzcuJt5UcfoZmjonVFkkAHSX/iDA2wgnMBLHtQxSbmsahzJZs/82yaKXdtcs3cGfaPGka5fBQTEHDDURhxrGgKmO6o2Ocu/9Y5zv9vOcK56rNxzCJIKQy17LGpwWIHlWEAU41TtqqRVM6SbqDhjdQOqeCTFBtEZMrrS7CEXs3jq/FSoosOnt6HaMs/cq6PR6wQzUXLTjCQiQDGejIukyQwW4yi5eHCfONMBF1pKgLfU98yNF2nuv8LMpNZJ0tKYcI0bv9uMMA/uM9AQmjkeMjkQx2NhtpkZk2SntIOZwitxjy4/dsVM6nqjz4JwHO7IyerVIJNaiqasb+532orCPO0R0oAuiU3fDXLmrv9AkBn8VyRjt9AJRdjCuIqihdSK7Q8lWCXAMdlrOEZLMiq63RQttIdJOldb2yfXI0jtP/pSzNgOj235biJIGkIRoIT0kf/gynfZ5mE+v7ssKYLUfKRD5k6UGLVOfuI9kKEqv26CGxbzYMilQ5GqBJ0+4CUrxY5UrVBsITrDB2g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(261022075727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YTlOTEVQNzBheTY1SGpyejNmYjlvd2VzOEVzVDltdnpGdVVpRjNWQkw1NnhT?=
 =?utf-8?B?QkxBcjJWdVBzdmdPSFFWZ3hMOEZpcjVNQkRja09OakdJODYyclBzQXlpUWdq?=
 =?utf-8?B?VWdNb01kT2RQakZHdzJka2JHc09iZ2xab05uUTVSeGxVQVFWcnNJaGJrTTJl?=
 =?utf-8?B?TnBvZWkxV2xqdGlqcEFOUGFRNXE4MnZuWFd2ampjMkJXcGpHNU9XVjBZREY4?=
 =?utf-8?B?ZFpOaXcrTTN0NXg0NFF0T05KTm41UkhEYjQ3NVVDdERua2VPaDJzVjlPVm1W?=
 =?utf-8?B?VzduVzRnOEpCNmRZckUrTUk3R0NTQ1ZaRHNLMUFtY2QrYnZxM1Yxc1E1WjBW?=
 =?utf-8?B?NklRMC94YkMxcnNUeWRiblMrYU5GZ1pXYWcvQkVDeCtlZkhZL01QWmU1VnBv?=
 =?utf-8?B?aTVWSUhpditGTytFcUVBODFUZnFUbVd0KzhyMVFobmRDMjhrNmVuVGo3aHJt?=
 =?utf-8?B?TWJLWDg5NnNSeEFZUFNpZmJZQjFmWXRCN3ZKTGVXSi9GejlZMTNmMHR3UGdF?=
 =?utf-8?B?SVhGZGFIWkZJcWkyVWVuWXFtL051ZytGZ0c5Ky9kSlBvcHFadGJsbENtTkJi?=
 =?utf-8?B?ZGhma0tMd25tMkJNdTA4N0Q1aExyNm5aK2M0d1ZEVG0xaytiSFBQQzBzbjll?=
 =?utf-8?B?bW5sVm9ETVA4M1l4UFM3NU8rUmh5bU13NUpmczUrdFEwZ29GWXBFQnFGdmNE?=
 =?utf-8?B?dExIaDN5RW1RS2hKUVozK2k2Tmh3a1Q3ZENyOHIvQVF0WU1reUkvam9pVGxI?=
 =?utf-8?B?SzJuNFB5RzJSbGVpdnFuSGpEWFpBRSs5S2NmckNLTGhJbzFsU1lHRWx5TnlM?=
 =?utf-8?B?QzFWV09JVUZNcDAvYjJsa1pIaXE2UzY5dGY5NnNqcnFEc0JJdUdBbkNqc2I5?=
 =?utf-8?B?Szh1OVllaXFka2VFWVR5a2JQSzQ0THlhdEkzaHc3UC96Z25iRUV6ZWYxdnAw?=
 =?utf-8?B?ZmhLTHBzR0hNeUFvd2NQQmRvUmtZaUhzQWNKMmZHOWxnWEVUWkhTT2I0NFBj?=
 =?utf-8?B?UDcvaGlwdnNmTmt2RDRmMk9DWHhLTXcrcnpHL3BrTG12QmE4aDZmMG50M05y?=
 =?utf-8?B?ekROK0FLREl6TnphQVJmckwvUENMQXlIdXM0Q2pkZzVVWnMzc0ZPU0M4QWps?=
 =?utf-8?B?dUg0WFZMaUE4ZG9GTEIzMHNLemYzeU5RTXBBWGZFR3YwK2J4MHkreXlNV0pJ?=
 =?utf-8?B?aEVydllOejlxcVFMUVVNY2h2VGF3aTZ2aEgzZDVsQWtvaXNqWVBraXEwckg4?=
 =?utf-8?B?VjQ3UTRsRy8rbDhOcWE4eVRUY04yQUFGUEh1OWlOS2ZRb2pMM3Q0TmE0TDU2?=
 =?utf-8?B?QWw3bFFydDd0dVYyT3k3d3RBYmxoUTRTOHMyUDlDMDk4NW90MHFuT1ZHT3c3?=
 =?utf-8?B?WHdtZlQ2VnVKRnMzRTF1WWZuT2pGd2lXWlFnbW03ektZVHR5UEF5UVV3OXVj?=
 =?utf-8?B?ckZXekdISHRpNDF4MDkzdHR6NFRLNEdYNFIyQnJnYUNrSExxRkNHVHB0QnQw?=
 =?utf-8?B?TkRNdzFKM25OcUEwQjRseTJwTUdpUDh6a1hNMXk3dGNRRnJtVGQ5UXhGb3Uy?=
 =?utf-8?B?VzFXQ21adktJUlpyUEZlQkY0UUpsM1FCNWJFY05ncWdpUHdDWUJEZXB5N1l0?=
 =?utf-8?B?VHR0eUQrY3FjM1RZTHJOeHBMRkU2SG45TkZuSEpWbngyeUErcTg0V1NBRHJF?=
 =?utf-8?B?RkJVbVFiclJQZ2c2dWVJdS9KaStsOG5MeTIwL2dzWWNJbC9XZmo4dFRPT2VW?=
 =?utf-8?B?Vi9aNGJTci9SVjg5R3pDUlFiRXFCdVNwWlIvdlF3c3BkRTRER1FwU2lRMjYr?=
 =?utf-8?B?U0JiaDdac1lCN0N6TzhHZW12Sy80VllhU1IvTWgvTlpwdkUxTEo3MzBDODdp?=
 =?utf-8?B?T1hWY2M4Um5jTmlyMDA1TS90NVZNQ3lkWVlLamR1RmtoNUZuUGtEREV1bGpk?=
 =?utf-8?B?bDFSZ2Z4S1RWZjk0bzFveWMyUjM1YkxnOWl2RFNDMjA1MWY5ZUhHOC9WaTNT?=
 =?utf-8?B?eWJSMkhESU1lSnBFMnlIYzdNb215T0xqRGtCdWpzRzNWalZaZGxMR3pjek5p?=
 =?utf-8?B?a1RlNFdrMzdKZjFFZ0ZhYXdPeWFPRmJmRkxOdXVCTUZ2T3B5MVJldkhFbWRt?=
 =?utf-8?B?bm1uOGRDVUx5UVlQN2JkV05oQnBxem9od09hUE1HQ29pOU81azNVYlVkbnND?=
 =?utf-8?B?UkdicEFwMGNXcVpmMERKaUU0VGgxbStCbFdLMHhOaHBlUmdveXB1Y0FFQXFv?=
 =?utf-8?B?cmlrSnArYm10Q0g2d2JOWWdnVHRqdTRJekU3dXVnN1pYRFVabVgxd1owT0xO?=
 =?utf-8?B?ZWd6Y3Y0MUZQWk1CN1F2QUdKYVllQU1zZm0vLzRZWDhsWDhzU3FtcEtOWUZw?=
 =?utf-8?Q?mg6PKl5UUO4FSDwE=3D?=
X-Exchange-RoutingPolicyChecked: nw17VvhDjH/DxMfVyta7oCHtx/l32wwbcpn22gxuExPmFlmubD0crULFhpKWE4/++mUMxoqHpK2hQIoxG9iI1CiiWM2cw2vEYkMPD11OnNJQ1nmnw1bpiwjmGPGuZXRRqSUESdwl0EkVDJsu/g50u+zE1R5rHn2RUMD+szZLCXEhtzs829P8uBmkI2fcrjeyXQ0d7XNxSX+cG6W1bPwT8fHMeNVjnrWVkwlQvm5UQ4S/J2C8Q5NKPfBHHW2HKUnslCWWYe+fyzf7GofxgwBHGEHyjUR5AOwt0Bna3PBfqVwZA5IdkGEbGE9EopOuDidsnL3AWtjEk6w9q+poZX/9Mg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 03ffd8af-5b60-4684-9323-08df57d042a5
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:46:49.4017 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O70GI/e9NSmL6w44Ejsm8aPX/LmSL1HREefmUzFlMb7JBTBtCWDFpp+fyNcnfFIpip5MRjfltBAa2oFd1DvIrR7uMQpmJ7kMcp/HMsJzyzM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6768
X-OriginatorOrg: intel.com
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 10/5/2026 4:33 PM, Umesh Nerlige Ramappa wrote:
> On GuC-based platforms, backend could switch work at a very fast rate
> determined by "timeslice_duration_ms". For a default value of 1 ms, the
> switching latencies could add up really quickly over the test duration.
>
> While this works fine, workaround and other factors that may kick in for
> some platforms at context switches add to the context switch latencies.
>
> Choose a reasonable timeslice for this test so that expected and actual
> busyness is within acceptable threshold. A 10ms timeslice works well for
> this specific use case.
>
> Closes: https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/4349
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
> ---
>   tests/intel/perf_pmu.c | 44 ++++++++++++++++++++++++++++++++++++++++++
>   1 file changed, 44 insertions(+)
>
> diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
> index 3a7f3410961f..b20f9bba1f9a 100644
> --- a/tests/intel/perf_pmu.c
> +++ b/tests/intel/perf_pmu.c
> @@ -405,6 +405,33 @@ busy_start(int gem_fd, const intel_ctx_t *ctx,
>   	gem_quiescent_gpu(gem_fd);
>   }
>   
> +static void set_timeslice(int cs, unsigned int value)
> +{
> +	unsigned int delay;
> +
> +	igt_debug("setting timeslice to %u ms\n", value);
> +	igt_assert_lte(0, igt_sysfs_printf(cs, "timeslice_duration_ms", "%u", value));
> +	igt_sysfs_scanf(cs, "timeslice_duration_ms", "%u", &delay);
> +	igt_assert_eq(delay, value);
> +}
> +
> +static int timeslice_fd(int fd, const struct intel_execution_engine2 *e)
> +{
> +	int sys, cs = -1;
> +	char buf[32];
> +
> +	sys = igt_sysfs_open(fd);
> +	igt_require(sys != -1);
> +
> +	snprintf(buf, sizeof(buf), "engine/%s", e->name);
> +	cs = openat(sys, buf, O_RDONLY);
> +	igt_require(cs != -1);
> +
> +	close(sys);
> +
> +	return cs;
> +}
> +

I think this could be removed by using 
gem_engine_property_scanf/gem_engine_property_printf below, which wrap 
the handling of the sysfs the file.
Apart from that the change LGTM.

Daniele

>   /*
>    * This test has a potentially low rate of catching the issue it is trying to
>    * catch. Or in other words, quite high rate of false negative successes. We
> @@ -420,6 +447,18 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
>   	const intel_ctx_t *tmp_ctx;
>   	int fd;
>   	uint64_t ahnd = get_reloc_ahnd(gem_fd, ctx->id), ahndN;
> +	unsigned int saved, cs;
> +
> +	/*
> +	 * Set a larger timeslice to minimize the engine busyness differences
> +	 * due to context switch times
> +	 */
> +	if (gem_using_guc_submission(gem_fd)) {
> +		cs = timeslice_fd(gem_fd, e);
> +		igt_assert(igt_sysfs_scanf(cs, "timeslice_duration_ms", "%u", &saved) == 1);
> +		igt_debug("initial timeslice %u ms\n", saved);
> +		set_timeslice(cs, 10);
> +	}
>   
>   	tmp_ctx = intel_ctx_create(gem_fd, &ctx->cfg);
>   	ahndN = get_reloc_ahnd(gem_fd, tmp_ctx->id);
> @@ -474,6 +513,11 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
>   	put_ahnd(ahnd);
>   	put_ahnd(ahndN);
>   
> +	if (gem_using_guc_submission(gem_fd)) {
> +		set_timeslice(cs, saved);
> +		close(cs);
> +	}
> +
>   	assert_within_epsilon(val, ts[1] - ts[0], tolerance);
>   	igt_assert_eq(val2, 0);
>   

