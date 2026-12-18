Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCAD0606A31D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 05:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fgg1w3oe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7BE0610F1AE;
	Fri, 18 Dec 2026 05:04:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D43110E13F
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 05:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797570173; x=1829106173;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:mime-version;
 bh=5FYR03Jx4YVL799Kd3KpeSAXcUwad9E9wtbpK4tYxRM=;
 b=fgg1w3oehMDDwKubz9GpbJlWOx3itRQguaZ33MpZYKbnOgoZBStKsi8U
 bzo1avrfnEBmBCV+05Qia0gUevTzw7A3W9taxwucNbV1m5sxMzeIc5RB3
 WvQqOcKOlDIKFQ4ChDJcqQW49pA+rurNTe6wWmZpPIuuQ3oj0g+KS4mAM
 dMD9To7mmqhJPsegwfRRW86YClsMG0Ly2f/0qkiLHrDqSO53GLqp827ou
 uT4O9AzkJaEkOCfFpf4Zk7CInuOOmMyzeiEedN7Lsbjc6WYGw7J64FsSZ
 uT1Wu/DMsdNALkj1qskU5wNSJaeAqQpGO9NVzgxzh+E9LjnOoKwN1XmJ8 g==;
X-CSE-ConnectionGUID: JiwfUkRQT0O7cWOIpZfy8A==
X-CSE-MsgGUID: 2YWNbk5kRYym/odjEmsTDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6852288"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208,217";a="6852288"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:02:52 -0800
X-CSE-ConnectionGUID: 8Q7jCRg0TpmKtzrYsvigmg==
X-CSE-MsgGUID: dLED/DoYSAmph7vC6SIo8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208,217";a="18657921"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:02:52 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 21:02:50 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 21:02:50 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 21:02:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xPK8MK4KuVcshihxXBpMadwovs69HOsV0D8H6/+jjaGyxQHc/xpjaxxdOWwHMUHYMkFXdcD3JcRiTevEN3ZNnTWnOoYZ7UApPGnQ/vo9f1dKZGVg76+PgAdmH5x+Ql6WfTG8eaKRNghNvWF35EwhDxc+pn8A1e8u4W3jOaDDy273ynVxnJd6Nazt/I+SyyUS1mQoIV27MD57965zGx+qxY+ccUG4ivKkekFtuJOKntmixafNx6VUp+5hzCFrClbgqqJSNY7KuDml8zBk7Nc5sh2wdF+7In9/K/x9AwT+H+xOHXUOC3RZQKhl00gSwnz47AdXIwH80gZ3LF1HysEsxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5FYR03Jx4YVL799Kd3KpeSAXcUwad9E9wtbpK4tYxRM=;
 b=RB9LlfbBP3sg595gJCLsjdkb57I7xTz3d80+RT9QCR+tywhqrMhsKkl3g7My1bnJucSxtNmGHKwe7GTBqnZUTDuUmla44l1hFuiNcfK0HhrbpxW4zXFSsArdR4PwLC/roY1hQU3Q3qMcITH0KFFnPORdFQ8LLFBiancgbd0PxPzT5sa9j9HcrQGQ/+NsheIVMw8NV5age9bE0WVRGy8taYsqedi2gRXe6r1yg+DwKx/BmZy0eVL7IDUmw+o/LKm9j66hDD0F95geroCE+4de6BX5wKUi1eU8mrDuzcr3VV6bXQ57R77xJLLqbn1068RGC18QnnoZsNSdomI650h6iA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by SJ5PPFF9DAC6756.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::863) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 05:02:47 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Fri, 18 Dec 2026
 05:02:47 +0000
Content-Type: multipart/alternative;
 boundary="------------GyL5J0MWT9mHhl0vu7q08uaf"
Message-ID: <9ca275f0-9b34-4126-9773-cf7b128ef0aa@intel.com>
Date: Fri, 18 Dec 2026 10:32:37 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/4] tests/intel/xe_err_injection: add CPER tracefs
 event format validation
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <igt-dev@lists.freedesktop.org>
CC: <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <raag.jadav@intel.com>,
 <mallesh.koujalagi@intel.com>, <sk.anirban@intel.com>
References: <20261216103500.2583912-1-ravi.kishore.koppuravuri@intel.com>
 <20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com>
X-ClientProxiedBy: MA5PR01CA0098.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a8::10) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|SJ5PPFF9DAC6756:EE_
X-MS-Office365-Filtering-Correlation-Id: 7176144a-0020-4c7c-ba03-08df5cc4286d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|56012099006|4143699003|11063799006|261009223027099003|6133799003|8096899003|18002099003|22082099003|261102123227099003|261022075727099003|261026121527099003|261022105027099003|261028144727099003|261022113327099003|261026140227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 31nDmMc2Ho28fJQc89OiwunexMAQpLq2U0y0ZcYjPdNi/G+mOM8fkQlz65r7ejqilIhSSRVpcCtRuUBQKbnzc0U+1L83OyuKBAI4aogrmHrPK5dXzsV6vgVCiQBa3Oolj3tb+T+8wg2WBSnOVc3Bh6fK7bz5JTff+ytnhwNt0gQ/Nk7dlTMrZzPJBDo38FRbtUCMHtCEaR8yELuluZ4iEWBcziWOAQM+Z6naBJ4VB79FV2cY8dQO/EW4FmtUCC3d1AAjNpXlnQffDA/nD7LIgcJxIxpzAb0BrYsFFnN9D1fGRIV4T2AlH+YYOSQu5EgNxuLh2VKyPIkMTIGctcgO1ye03FFhlFMDn8GuBeNd3F0UwrRopaVWut+iF/g1ORT+sJciZpJ5uiHgvX4OmQTt/3WUJBQZVBJcfKv5P2tihuDQHDC3NwpUoyXCeAO1RTNHI+bFbYrUUdD0PXChAfSogA2PF+aVTuFkt2I5Pw8Hvsj4nVxjM+s6rxHWz0dV7Bl7wZvW3mNXUwM54ib7T5sNwjReUBxE29kfRGa3FnKxG4OrbSKl98aX0vz8ecfMNjluJis+y/3jj7wi23w+M4R8ZrzRawx4OKqBrSPIs0rk6FBjG1hyp1DKC7qFyfufKMG+NfZ7+ld8kRw/KGJGB1bppSsmvbAfffbDHH7u7sAiso4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(8096899003)(18002099003)(22082099003)(261102123227099003)(261022075727099003)(261026121527099003)(261022105027099003)(261028144727099003)(261022113327099003)(261026140227099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dXl1UUZBVFR6WTRHRlhYRUJMYUU4bkxueGQzQ0pFMzB5K2dBcVdsdnp4SmVK?=
 =?utf-8?B?NjhrRGJVQU5LTy80MmpIVEYrcTI3dnJqOXhRdEFlNTkvREJPZndPWk5adUlH?=
 =?utf-8?B?OVdjWUlpUXp1MkZ6SzBpSGo1aUl5TFdna1VNZU9makpoeDlWdVdYOUZ6dUtW?=
 =?utf-8?B?UW5KWjlCT2xLZ0lLM3lud3FsMXIyN285TnRsbENGU3Q0SUxvbEZjcVRHZTIy?=
 =?utf-8?B?a0RNNG9iaWMrbGgyTW8wV2pacmdGQVhLZUdTOFMyWFNFZVVGT093N01jeDUr?=
 =?utf-8?B?dmJXNi9lKzBpWis0V2JicW5OL2ZvUndVRzMrSTJLV2d6dG9tU2N1M0NDbEV6?=
 =?utf-8?B?aEFJcXJ3RUhpMzhJc2VWWFprMWpVZ21QNlFuMFhpUC84WGN6c3hXMHI1N05O?=
 =?utf-8?B?TU1zMTZ6VmJDdmRCeFBSRGMwZDRvVWxPSnNob1lIRlRZZUFhRytLUk9ERVRT?=
 =?utf-8?B?a1UvQ3RNNkZFREVEWUxQQVBQdU1JQndRMzF3TlB0WllyNkVwODNBV3VYczFB?=
 =?utf-8?B?V0xyT3REclpubS9YaE8rWmpsY29QanA2WUorTGFZaW5ob0xITlpyQ25qZ3lB?=
 =?utf-8?B?djIwNVNqSTVNUGQwallva01nQXR3NkJPRXk1Qk9xR2Qxa0pJQUtXYmtSd2ZT?=
 =?utf-8?B?T1hyczUrMkFnaUh0V1pIVW1RcWpGTmJuYkFSMFhrZFMvWkpNckY1OWUxUnh6?=
 =?utf-8?B?N0hPZTBIaWUvR0FTZHl1SVh0MW5Jc0dManFPTFpqTEV0bzNpZko1eCtGdk9o?=
 =?utf-8?B?cFRaa2R6OXhBbklIcGFXZ1g5ZWNhdUtCRkFSVHBGMXorSi9zMGlWaFZ2MzNE?=
 =?utf-8?B?eDIwVWthN1pHY0VlN29IZXU0TWV0aDVUQnhhUmsra3NEUEdUMHVrZVBtTEtr?=
 =?utf-8?B?Zks3T2VTQnlmbFNtZ1ovS2dVSTdwMTlYNk5mS1FxS3hPNEhBalJDS1lRQU5I?=
 =?utf-8?B?VXJNc2h2Zzg1NTZQLzBKcVBzVUVxdy9HRnV6eTBvZ2E5QkxXWGhaT1dwaDM3?=
 =?utf-8?B?QStMSEx3VWErS1EvNlJFYW5yRlgweHV5MFpoVEw2RDd2bWlndWlsV055SHlR?=
 =?utf-8?B?ZTlnSVFtVFNCME5jdTl6b21wbTFkU1ZlMVhYWkV2WS9vRFF5dFhyek1rYlNa?=
 =?utf-8?B?anlua0lQeXMvNmpNNkpqRExjdndJN1hTZlNNTHVGNDFQYXQ2di92cWJlc1FI?=
 =?utf-8?B?U3g3YnpNTXJsTTVJRHdZTitNOHNoM0FUSzl3T1grbVZNNStxbk4vaXZScEN6?=
 =?utf-8?B?L0VvbVBwY3pmWDF6WVJZOE53eXV5UFpWVEVoYXpxYXV0QXFqYzN2ektDRUpQ?=
 =?utf-8?B?aGVvR2ZOelAwQnRLQ3lHdWFlaVNWSzBHYkdoUWtPOUxmZ1NhWS9WdXcxUVMv?=
 =?utf-8?B?WFl4L3UxN2JYQXJ2OGl4NDYzK3FML2M4SEJpWnFVUDJvelJXT2Fld0lWTlJx?=
 =?utf-8?B?V2dKRGZDY2I4am1veWZnK0RjcmEwUnZuYVJ2M2lvVC9MSjdRbWtYaXVtSTIv?=
 =?utf-8?B?TFZxMWtiS3Nocy9NWlVtWm5EaWFPTzJEYXB0R292ZklGMXVDYmdBbzNMaDBC?=
 =?utf-8?B?Qm16UjJwcHkvSVYrTWRWYkl2dEtBeVRoWUlUdjM4OGJiWTQ0dGRiTmZBTXN3?=
 =?utf-8?B?Nk1vMzc2Q1RJdzl2RjNjaVlYVXhGOGtHT2xoUndZcGYrNjhIUFlncnNuYlMr?=
 =?utf-8?B?TllROTIrUGxoUWQvNWliQk1pQVJkaXgrdUhPSkhJd1ZjOHFDQTJ6YVZVc0tH?=
 =?utf-8?B?d25HbWtpWk9WT2xqcmRCNDkrc0t5YnNncHFKODVmTXVuVWVEQmQxS1VhZGtj?=
 =?utf-8?B?NmJNRzR0dlNLRC9jRXlzUzJoK0xjNGtndUtoVExvT1Z5RmhzaVptN2puaE95?=
 =?utf-8?B?a2hrTkhHcXd6WXluSVphKzhQY3F4OXE1NlBwbWFyNndZTnJIVkNZbkhhdmhP?=
 =?utf-8?B?NEYwVHNXempPck54eUhlWUM3WXB0eTZMZDNTUlN4K3Q4T0VUekpBUExjTVgy?=
 =?utf-8?B?UVkrR0tDeW91M0hKNXBVV2psK3ZYRGY5dEptSjdKUmRxc0dFK3BSRUp4eFZK?=
 =?utf-8?B?dyt2M1lJOGJOQXlYQkZvZ0kxY0llcDAwUWg1aEx4WlAxbjhOOUdsMHk2a1lK?=
 =?utf-8?B?akphY3cySVpaRWRZdnh2WFNVM04rKzdiaktIcjJZdU5UOFcrbUgzLzR3VmtX?=
 =?utf-8?B?VXdIcjZVNkY2aEdraGR6TDJpVGZTT2dlSGhXZ05va3AxQTJwZDlsSlVaSXFJ?=
 =?utf-8?B?WE1lb3JZTlpRY05ZQ29HMDhjNjBRVm5pV0dVQzNrbkZBUFJUMUVMbC9CYVpT?=
 =?utf-8?B?OC9TVGNlaXpPemdVYnJvRHRGcHFsaWF5M3FsaCtoSUs3V2hBMTdoazRFMzhY?=
 =?utf-8?Q?L+G2mVH08lvgrdIs=3D?=
X-Exchange-RoutingPolicyChecked: Kjk/wQgVQ3J/Zo36BDUYHzUkaxgfrFAdISCszzSHzgMghSgyNxjLITB5wjgaglYsAggvBDzU9P/nMgcVEZNHnTiFSHT6LImiEoaTd5aeujSyow+Jdt0T+Sh8E2+y6HIanojYpm+B6kdcnmxIeQJSrh4RP84PAL22PZcAAhVUT3cJ45k4RQA0cI6dHcREGh8fcXSlAHnIEAemA3u5gP5Rd8c7lmniWRdSJ2DfTiXyL/RmyXTpQo22azwLypTzjYnuZ6Y7e+1qD3ja2FxPpka4mMe5VD95WmKTwMYp7vNvsEY3gweEOwYNedvBy8eMfTLEwhG+JyBhghIaeSke3se8xA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7176144a-0020-4c7c-ba03-08df5cc4286d
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:02:47.7754 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fd7joCSdUuw82t/CfZbq8zmE8zQT8XqvcPs2aYtN6SO/9sUd0fq2VELsnMmNe5WrfWpVYo2Aeljez2b0R9J9Uw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFF9DAC6756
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------GyL5J0MWT9mHhl0vu7q08uaf
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Ravi,

On 16-12-2026 16:04, Ravi Kishore Koppuravuri wrote:
> Add Common Platform Error Record (CPER) tracefs paths and verify the
> existence of xe_error_cper event and cper_on_query sysfs entry, exposes
> the expected format fields, and supports enable/disable through tracefs
> and sysfs
>
> Signed-off-by: Ravi Kishore Koppuravuri<ravi.kishore.koppuravuri@intel.com>
> ---
> v4:
>    - Removed redundant macro TRACEFS_TRACE_CLEAR (Soham)
>    - Replaced is_dir_exist() with access() (Soham)
>    - Handled error handling scenarios before asserting on failure (Soham)
>    - Created assert_attr_value() and get_cper_on_query_path() to avoid code redundancy (Soham)
>    - Cosmetic changes (Soham & Kamil)
>
> v3:
>    - Introduced validation of configuring cper_on_query sysfs entry for CPER records
> ---
>   tests/intel/xe_cper.h          |  19 ++++
>   tests/intel/xe_err_injection.c | 196 +++++++++++++++++++++++++++++++++
>   2 files changed, 215 insertions(+)
>   create mode 100644 tests/intel/xe_cper.h
>
> diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
> new file mode 100644
> index 000000000..74003eb2d
> --- /dev/null
> +++ b/tests/intel/xe_cper.h
> @@ -0,0 +1,19 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef XE_CPER_H
> +#define XE_CPER_H
> +
> +/* CPER: Common Platform Error Record, the UEFI-defined format for reporting hardware errors */
> +
> +/* tracefs paths */
> +#define TRACEFS_ROOT		"/sys/kernel/tracing"
> +#define XE_CPER_EVENT_DIR	TRACEFS_ROOT "/events/xe/xe_error_cper"
> +#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR "/enable"
> +#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR "/format"
> +#define TRACEFS_TRACE_PIPE	TRACEFS_ROOT "/trace_pipe"
> +#define TRACEFS_TRACE		TRACEFS_ROOT "/trace"
> +
> +#endif /* XE_CPER_H */
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index 78974ee3c..8ccfc476f 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -13,18 +13,23 @@
>    */
>   
>   #include <fcntl.h>
> +#include <limits.h>
>   #include <stdio.h>
>   #include <stdlib.h>
>   #include <string.h>
>   #include <time.h>
>   #include <unistd.h>
> +#include <sys/types.h>
> +#include <sys/stat.h>
Make it alphabetical.
>   
>   #include "igt.h"
> +#include "lib/igt_device.h"
>   #include "lib/igt_drm_ras_nl.h"
>   #include "lib/intel_chipset.h"
>   #include "lib/intel_reg.h"
>   #include "lib/intel_compute.h"
>   
> +#include "xe_cper.h"
>   #include "xe_drm.h"
>   #include "xe/xe_ioctl.h"
>   #include "xe/xe_mmio.h"
> @@ -539,6 +544,178 @@ static void require_cri_gpu(int fd)
>   		      "This test requires CRI GPU, but found device ID 0x%04x\n", dev_id);
>   }
>   
> +/* ========== CPER (Common Platform Error Record) helper functions ========== */
Is this needed ?
> +/**
> + * configure_xe_cper_tracefs - enable / disable the xe_error_cper trace event
> + */
Include parameter description.
> +static void configure_xe_cper_tracefs(bool state)
configure_xe_cper_tracefs & configure_xe_cper_on_query both functions 
open a path, write '0'/'1' and check the result. Could a common 
write_attr(path, state) helper be shared?
> +{
> +	const char val = state ? '1' : '0';
> +	ssize_t ret;
> +	int fd;
> +
> +	fd = open(XE_CPER_ENABLE, O_WRONLY);
> +	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", XE_CPER_ENABLE,
> +		     strerror(errno));
> +	ret = write(fd, &val, 1);
> +	close(fd);
> +	igt_assert_f(ret == 1, "Failed to write '%c' to %s: %s\n", val,
If an assert fails after the event or cper_on_query was enabled, the 
setting stays enabled. The original value is also never saved. Can the 
original state be restored on exit, including on failure (for example 
via igt_fixture or an exit handler)?
> +		     XE_CPER_ENABLE, ret < 0 ? strerror(errno) : "short write");
> +	igt_info("Trace event %sabled: %s\n", state ? "en" : "dis", XE_CPER_ENABLE);
> +}
> +
> +/**
> + * tracefs_clear_trace - wipe the trace ring buffer
> + */
> +static void tracefs_clear_trace(void)
This function is unused and will trigger -Wunused-function. Should it be 
removed ?
> +{
> +	int fd = open(TRACEFS_TRACE, O_WRONLY | O_TRUNC);

> +
> +	igt_assert_f(fd >= 0, "Cannot clear trace buffer %s: %s\n", TRACEFS_TRACE,
> +		     strerror(errno));
> +	close(fd);
> +	igt_info("Cleared trace buffer: %s\n", TRACEFS_TRACE);
> +}
> +
> +/**
> + * get_cper_on_query_path - build the sysfs path of the device's cper_on_query attribute
> + */
> +static void get_cper_on_query_path(int drm_fd, char *path, size_t size)
> +{
> +	char pci_slot_name[NAME_MAX];
> +
> +	igt_device_get_pci_slot_name(drm_fd, pci_slot_name);
> +	snprintf(path, size, "/sys/bus/pci/devices/%s/cper_on_query", pci_slot_name);
Should the snprintf() truncation be checked (for size), so that a wrong 
path fails with a clear message?
> +}
> +
> +/**
> + * configure_xe_cper_on_query - enable or disable the device's cper_on_query sysfs attribute
> + */
> +static void configure_xe_cper_on_query(int drm_fd, bool state)
configure_xe_cper_tracefs & configure_xe_cper_on_query both functions 
open a path, write '0'/'1' and check the result. Could a common 
write_attr(path, state) helper be shared?
> +{
> +	const char val = state ? '1' : '0';
> +	char path[PATH_MAX];
> +	ssize_t ret;
> +	int fd;
> +
> +	get_cper_on_query_path(drm_fd, path, sizeof(path));
> +
> +	fd = open(path, O_WRONLY);
> +	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", path, strerror(errno));
> +
> +	ret = write(fd, &val, 1);
> +	close(fd);
> +	igt_assert_f(ret == 1, "Failed to %s cper_on_query at %s: %s\n",
> +		     state ? "enable" : "disable", path,
> +		     ret < 0 ? strerror(errno) : "short write");
> +
> +	igt_info("%sabled: %s\n", state ? "en" : "dis", path);
The message is hard to read and hard to grep. Would "cper_on_query 
enabled/disabled: %s" be clearer?
Is the same igt_info("... %sabled") pattern in 
configure_xe_cper_tracefs() also worth changing?
> +}
> +
> +/*
> + * Match whole field names so that e.g. "cper" is not satisfied by "cper_len".
> + * Fields appear as "field:<type> <name>;" or "field:<type> <name>[<n>];".
> + */
> +static bool format_has_field(const char *format, const char *field_name)
> +{
> +	size_t len = strlen(field_name);
> +	const char *pos = format;
> +
> +	while ((pos = strstr(pos, field_name))) {
> +		if (pos > format && pos[-1] == ' ' &&
> +		    (pos[len] == ';' || pos[len] == '['))
> +			return true;
> +		pos += len;
> +	}
> +
> +	return false;
> +}
> +
> +/**
> + * assert_attr_value - assert the first character of a tracefs/sysfs attribute
> + */
> +static void assert_attr_value(const char *path, char expected)
> +{
> +	ssize_t bytes_read;
> +	char val;
> +	int fd;
> +
> +	fd = open(path, O_RDONLY);
> +	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", path, strerror(errno));
> +	bytes_read = read(fd, &val, 1);
> +	close(fd);
> +	igt_assert_f(bytes_read == 1, "Failed to read %s: %s\n", path,
> +		     bytes_read < 0 ? strerror(errno) : "empty file");
> +	igt_assert_f(val == expected, "%s: expected '%c', got '%c'\n", path, expected, val);
> +}
> +
> +/**
> + * SUBTEST: cper_validate_tracefs_event
> + * Description: Verify that the xe_error_cper tracefs event exists, that its
> + *		format has the expected fields (dev, platform_id, fru_id, sev,
> + *		ihdr_raw, cper_len, cper), and that it can be enabled and
> + *		disabled.
Be consistent with igt_describe() description.
> + */
> +
> +/**
> + * test_cper_validate_tracefs_event - verify the tracefs event directory and format
> + * file contain the expected field names emitted by the xe_error_cper
> + * TRACE_EVENT definition (TP_STRUCT__entry fields).
> + */
> +static void test_cper_validate_tracefs_event(int drm_fd)
> +{
> +	static const char * const fields[] = {
> +		"dev", "platform_id", "fru_id", "sev", "ihdr_raw", "cper_len", "cper",
> +	};
> +	char cper_on_query_path[PATH_MAX];
> +	char buf[4096] = { 0 };
> +	ssize_t n;
Can the generic names fields, buf and n be made specific, for example 
cper_fields, format_buf and len?
Is 4096 bytes enough, and is a single read() safe against a short read? 
A truncated format would cause a false "Missing field" failure.
> +	int fd;
> +
> +	igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0,
igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0, ...) is a block that 
is likely to be needed by every CPER test. Would a small 
require_cper_tracefs() helper avoid repeating it?
> +		      "xe_error_cper trace event not present at %s\n"
> +		      "(kernel xe driver may not have CONFIG_TRACING enabled)\n",
> +		      XE_CPER_EVENT_DIR);
> +
> +	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
> +	igt_require_f(access(cper_on_query_path, F_OK) == 0,
> +		      "cper_on_query sysfs attribute not present at %s\n", cper_on_query_path);
> +
> +	fd = open(XE_CPER_FORMAT, O_RDONLY);
> +	igt_assert_f(fd >= 0, "Cannot open %s: %s\n", XE_CPER_FORMAT,
> +		     strerror(errno));
> +	n = read(fd, buf, sizeof(buf) - 1);
> +	close(fd);
> +	igt_assert_f(n > 0, "Empty format file at %s\n", XE_CPER_FORMAT);
> +	buf[n] = '\0';
> +
> +	/* Verify that all TP_STRUCT__entry fields are present in the format */
> +	for (size_t i = 0; i < ARRAY_SIZE(fields); i++)
> +		igt_assert_f(format_has_field(buf, fields[i]),
> +			     "Missing '%s' field in xe_error_cper format\n", fields[i]);
> +
> +	igt_info("xe_error_cper tracefs format verified:\n"
> +		     "Below is the content of %s:\n"
> +		     "=========================================\n"
> +		     "%s"
> +		     "=========================================\n"
> +		     "\n", XE_CPER_FORMAT, buf);
The continuation lines are also misaligned with the opening parenthesis. 
Should it be debug log?
> +
> +	/* Verify enable/disable toggle */
> +	configure_xe_cper_tracefs(true);
> +	assert_attr_value(XE_CPER_ENABLE, '1');
> +
> +	configure_xe_cper_tracefs(false);
The test forces both attributes to '0' at the end. If they were enabled 
before the test, this changes the system state. Should the original 
values be restored instead?
> +	assert_attr_value(XE_CPER_ENABLE, '0');
> +
> +	/* Verify cper_on_query sysfs attribute can be toggled */
> +	configure_xe_cper_on_query(drm_fd, true);
> +	assert_attr_value(cper_on_query_path, '1');
> +
> +	configure_xe_cper_on_query(drm_fd, false);
ditto.
> +	assert_attr_value(cper_on_query_path, '0');
> +}
> +
>   enum xe_err_injection_type {
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ,
>   	XE_CORE_COMPUTE_UNCORR_ERR_INJ_POST_RECOVERY_WL,
> @@ -570,6 +747,21 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
>   	}
>   }
>   
> +enum xe_cper_test {
> +	XE_CPER_VALIDATE_TRACEFS_EVENT,
> +};
> +
> +static void run_cper_test(enum xe_cper_test test, int fd)
> +{
> +	switch (test) {
> +	case XE_CPER_VALIDATE_TRACEFS_EVENT:
> +		test_cper_validate_tracefs_event(fd);
> +		break;
> +	default:
> +		igt_info("Invalid CPER test specified\n");

Should it use igt_assert_f() or igt_fail() so an invalid test value is 
not silently ignored?

Regards,
Soham

> +	}
> +}
> +
>   int igt_main()
>   {
>   	int fd;
> @@ -616,6 +808,10 @@ int igt_main()
>   	igt_subtest("inject_core_compute_corr_error_once")
>   		inject_error(XE_CORE_COMPUTE_CORR_ERR_INJ_ONCE, &mmio, fd);
>   
> +	igt_describe("Validate the xe_error_cper tracefs event, its format, and enable toggles.");
> +	igt_subtest("cper_validate_tracefs_event")
> +		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, fd);
> +
>   	igt_fixture() {
>   		xe_mmio_access_fini(&mmio);
>   		drm_close_driver(fd);
--------------GyL5J0MWT9mHhl0vu7q08uaf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p>Hi Ravi,</p>
    <div class="moz-cite-prefix">On 16-12-2026 16:04, Ravi Kishore
      Koppuravuri wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">Add Common Platform Error Record (CPER) tracefs paths and verify the
existence of xe_error_cper event and cper_on_query sysfs entry, exposes
the expected format fields, and supports enable/disable through tracefs
and sysfs

Signed-off-by: Ravi Kishore Koppuravuri <a class="moz-txt-link-rfc2396E" href="mailto:ravi.kishore.koppuravuri@intel.com">&lt;ravi.kishore.koppuravuri@intel.com&gt;</a>
---
v4:
  - Removed redundant macro TRACEFS_TRACE_CLEAR (Soham)
  - Replaced is_dir_exist() with access() (Soham)
  - Handled error handling scenarios before asserting on failure (Soham)
  - Created assert_attr_value() and get_cper_on_query_path() to avoid code redundancy (Soham)
  - Cosmetic changes (Soham &amp; Kamil)

v3:
  - Introduced validation of configuring cper_on_query sysfs entry for CPER records
---
 tests/intel/xe_cper.h          |  19 ++++
 tests/intel/xe_err_injection.c | 196 +++++++++++++++++++++++++++++++++
 2 files changed, 215 insertions(+)
 create mode 100644 tests/intel/xe_cper.h

diff --git a/tests/intel/xe_cper.h b/tests/intel/xe_cper.h
new file mode 100644
index 000000000..74003eb2d
--- /dev/null
+++ b/tests/intel/xe_cper.h
@@ -0,0 +1,19 @@
+/* SPDX-License-Identifier: MIT */
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#ifndef XE_CPER_H
+#define XE_CPER_H
+
+/* CPER: Common Platform Error Record, the UEFI-defined format for reporting hardware errors */
+
+/* tracefs paths */
+#define TRACEFS_ROOT		&quot;/sys/kernel/tracing&quot;
+#define XE_CPER_EVENT_DIR	TRACEFS_ROOT &quot;/events/xe/xe_error_cper&quot;
+#define XE_CPER_ENABLE		XE_CPER_EVENT_DIR &quot;/enable&quot;
+#define XE_CPER_FORMAT		XE_CPER_EVENT_DIR &quot;/format&quot;
+#define TRACEFS_TRACE_PIPE	TRACEFS_ROOT &quot;/trace_pipe&quot;
+#define TRACEFS_TRACE		TRACEFS_ROOT &quot;/trace&quot;
+
+#endif /* XE_CPER_H */
diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
index 78974ee3c..8ccfc476f 100644
--- a/tests/intel/xe_err_injection.c
+++ b/tests/intel/xe_err_injection.c
@@ -13,18 +13,23 @@
  */
 
 #include &lt;fcntl.h&gt;
+#include &lt;limits.h&gt;
 #include &lt;stdio.h&gt;
 #include &lt;stdlib.h&gt;
 #include &lt;string.h&gt;
 #include &lt;time.h&gt;
 #include &lt;unistd.h&gt;
+#include &lt;sys/types.h&gt;
+#include &lt;sys/stat.h&gt;</pre>
    </blockquote>
    Make it alphabetical.
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
 
 #include &quot;igt.h&quot;
+#include &quot;lib/igt_device.h&quot;
 #include &quot;lib/igt_drm_ras_nl.h&quot;
 #include &quot;lib/intel_chipset.h&quot;
 #include &quot;lib/intel_reg.h&quot;
 #include &quot;lib/intel_compute.h&quot;
 
+#include &quot;xe_cper.h&quot;
 #include &quot;xe_drm.h&quot;
 #include &quot;xe/xe_ioctl.h&quot;
 #include &quot;xe/xe_mmio.h&quot;
@@ -539,6 +544,178 @@ static void require_cri_gpu(int fd)
 		      &quot;This test requires CRI GPU, but found device ID 0x%04x\n&quot;, dev_id);
 }
 
+/* ========== CPER (Common Platform Error Record) helper functions ========== */</pre>
    </blockquote>
    Is this needed ?&nbsp;
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+/**
+ * configure_xe_cper_tracefs - enable / disable the xe_error_cper trace event
+ */</pre>
    </blockquote>
    Include parameter description.&nbsp;
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+static void configure_xe_cper_tracefs(bool state)</pre>
    </blockquote>
    <span style="white-space: pre-wrap">configure_xe_cper_tracefs </span>&amp;
    configure_xe_cper_on_query both functions open a path, write '0'/'1'
    and check the result. Could a common write_attr(path, state) helper
    be shared?
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+{
+	const char val = state ? '1' : '0';
+	ssize_t ret;
+	int fd;
+
+	fd = open(XE_CPER_ENABLE, O_WRONLY);
+	igt_assert_f(fd &gt;= 0, &quot;Cannot open %s: %s\n&quot;, XE_CPER_ENABLE,
+		     strerror(errno));
+	ret = write(fd, &amp;val, 1);
+	close(fd);
+	igt_assert_f(ret == 1, &quot;Failed to write '%c' to %s: %s\n&quot;, val,</pre>
    </blockquote>
    If an assert fails after the event or cper_on_query was enabled, the
    setting stays enabled. The original value is also never saved. Can
    the original state be restored on exit, including on failure (for
    example via igt_fixture or an exit handler)?
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+		     XE_CPER_ENABLE, ret &lt; 0 ? strerror(errno) : &quot;short write&quot;);
+	igt_info(&quot;Trace event %sabled: %s\n&quot;, state ? &quot;en&quot; : &quot;dis&quot;, XE_CPER_ENABLE);
+}
+
+/**
+ * tracefs_clear_trace - wipe the trace ring buffer
+ */
+static void tracefs_clear_trace(void)</pre>
    </blockquote>
    This function is unused and will trigger -Wunused-function. Should
    it be removed ?
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+{
+	int fd = open(TRACEFS_TRACE, O_WRONLY | O_TRUNC);</pre>
    </blockquote>
    <br>
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+
+	igt_assert_f(fd &gt;= 0, &quot;Cannot clear trace buffer %s: %s\n&quot;, TRACEFS_TRACE,
+		     strerror(errno));
+	close(fd);
+	igt_info(&quot;Cleared trace buffer: %s\n&quot;, TRACEFS_TRACE);
+}
+
+/**
+ * get_cper_on_query_path - build the sysfs path of the device's cper_on_query attribute
+ */
+static void get_cper_on_query_path(int drm_fd, char *path, size_t size)
+{
+	char pci_slot_name[NAME_MAX];
+
+	igt_device_get_pci_slot_name(drm_fd, pci_slot_name);
+	snprintf(path, size, &quot;/sys/bus/pci/devices/%s/cper_on_query&quot;, pci_slot_name);</pre>
    </blockquote>
    Should the snprintf() truncation be checked (for size), so that a
    wrong path fails with a clear message?
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+}
+
+/**
+ * configure_xe_cper_on_query - enable or disable the device's cper_on_query sysfs attribute
+ */
+static void configure_xe_cper_on_query(int drm_fd, bool state)</pre>
    </blockquote>
    <span style="white-space: pre-wrap;">configure_xe_cper_tracefs </span>&amp;
    configure_xe_cper_on_query both functions open a path, write '0'/'1'
    and check the result. Could a common write_attr(path, state) helper
    be shared?
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+{
+	const char val = state ? '1' : '0';
+	char path[PATH_MAX];
+	ssize_t ret;
+	int fd;
+
+	get_cper_on_query_path(drm_fd, path, sizeof(path));
+
+	fd = open(path, O_WRONLY);
+	igt_assert_f(fd &gt;= 0, &quot;Cannot open %s: %s\n&quot;, path, strerror(errno));
+
+	ret = write(fd, &amp;val, 1);
+	close(fd);
+	igt_assert_f(ret == 1, &quot;Failed to %s cper_on_query at %s: %s\n&quot;,
+		     state ? &quot;enable&quot; : &quot;disable&quot;, path,
+		     ret &lt; 0 ? strerror(errno) : &quot;short write&quot;);
+
+	igt_info(&quot;%sabled: %s\n&quot;, state ? &quot;en&quot; : &quot;dis&quot;, path);</pre>
    </blockquote>
    The message is hard to read and hard to grep. Would &quot;cper_on_query
    enabled/disabled: %s&quot; be clearer?<br>
    Is the same igt_info(&quot;... %sabled&quot;) pattern in
    configure_xe_cper_tracefs() also worth changing?
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+}
+
+/*
+ * Match whole field names so that e.g. &quot;cper&quot; is not satisfied by &quot;cper_len&quot;.
+ * Fields appear as &quot;field:&lt;type&gt; &lt;name&gt;;&quot; or &quot;field:&lt;type&gt; &lt;name&gt;[&lt;n&gt;];&quot;.
+ */
+static bool format_has_field(const char *format, const char *field_name)
+{
+	size_t len = strlen(field_name);
+	const char *pos = format;
+
+	while ((pos = strstr(pos, field_name))) {
+		if (pos &gt; format &amp;&amp; pos[-1] == ' ' &amp;&amp;
+		    (pos[len] == ';' || pos[len] == '['))
+			return true;
+		pos += len;
+	}
+
+	return false;
+}
+
+/**
+ * assert_attr_value - assert the first character of a tracefs/sysfs attribute
+ */
+static void assert_attr_value(const char *path, char expected)
+{
+	ssize_t bytes_read;
+	char val;
+	int fd;
+
+	fd = open(path, O_RDONLY);
+	igt_assert_f(fd &gt;= 0, &quot;Cannot open %s: %s\n&quot;, path, strerror(errno));
+	bytes_read = read(fd, &amp;val, 1);
+	close(fd);
+	igt_assert_f(bytes_read == 1, &quot;Failed to read %s: %s\n&quot;, path,
+		     bytes_read &lt; 0 ? strerror(errno) : &quot;empty file&quot;);
+	igt_assert_f(val == expected, &quot;%s: expected '%c', got '%c'\n&quot;, path, expected, val);
+}
+
+/**
+ * SUBTEST: cper_validate_tracefs_event
+ * Description: Verify that the xe_error_cper tracefs event exists, that its
+ *		format has the expected fields (dev, platform_id, fru_id, sev,
+ *		ihdr_raw, cper_len, cper), and that it can be enabled and
+ *		disabled.</pre>
    </blockquote>
    Be consistent with&nbsp;<span style="white-space: pre-wrap">igt_describe() description.</span>
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+ */
+
+/**
+ * test_cper_validate_tracefs_event - verify the tracefs event directory and format
+ * file contain the expected field names emitted by the xe_error_cper
+ * TRACE_EVENT definition (TP_STRUCT__entry fields).
+ */
+static void test_cper_validate_tracefs_event(int drm_fd)
+{
+	static const char * const fields[] = {
+		&quot;dev&quot;, &quot;platform_id&quot;, &quot;fru_id&quot;, &quot;sev&quot;, &quot;ihdr_raw&quot;, &quot;cper_len&quot;, &quot;cper&quot;,
+	};
+	char cper_on_query_path[PATH_MAX];
+	char buf[4096] = { 0 };
+	ssize_t n;</pre>
    </blockquote>
    Can the generic names fields, buf and n be made specific, for
    example cper_fields, format_buf and len?<br>
    Is 4096 bytes enough, and is a single read() safe against a short
    read? A truncated format would cause a false &quot;Missing field&quot;
    failure.
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+	int fd;
+
+	igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0,</pre>
    </blockquote>
    igt_require_f(access(XE_CPER_EVENT_DIR, F_OK) == 0, ...) is a block
    that is likely to be needed by every CPER test. Would a small
    require_cper_tracefs() helper avoid repeating it?
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+		      &quot;xe_error_cper trace event not present at %s\n&quot;
+		      &quot;(kernel xe driver may not have CONFIG_TRACING enabled)\n&quot;,
+		      XE_CPER_EVENT_DIR);
+
+	get_cper_on_query_path(drm_fd, cper_on_query_path, sizeof(cper_on_query_path));
+	igt_require_f(access(cper_on_query_path, F_OK) == 0,
+		      &quot;cper_on_query sysfs attribute not present at %s\n&quot;, cper_on_query_path);
+
+	fd = open(XE_CPER_FORMAT, O_RDONLY);
+	igt_assert_f(fd &gt;= 0, &quot;Cannot open %s: %s\n&quot;, XE_CPER_FORMAT,
+		     strerror(errno));
+	n = read(fd, buf, sizeof(buf) - 1);
+	close(fd);
+	igt_assert_f(n &gt; 0, &quot;Empty format file at %s\n&quot;, XE_CPER_FORMAT);
+	buf[n] = '\0';
+
+	/* Verify that all TP_STRUCT__entry fields are present in the format */
+	for (size_t i = 0; i &lt; ARRAY_SIZE(fields); i++)
+		igt_assert_f(format_has_field(buf, fields[i]),
+			     &quot;Missing '%s' field in xe_error_cper format\n&quot;, fields[i]);
+
+	igt_info(&quot;xe_error_cper tracefs format verified:\n&quot;
+		     &quot;Below is the content of %s:\n&quot;
+		     &quot;=========================================\n&quot;
+		     &quot;%s&quot;
+		     &quot;=========================================\n&quot;
+		     &quot;\n&quot;, XE_CPER_FORMAT, buf);</pre>
    </blockquote>
    The continuation lines are also misaligned with the opening
    parenthesis. Should it be debug log?
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+
+	/* Verify enable/disable toggle */
+	configure_xe_cper_tracefs(true);
+	assert_attr_value(XE_CPER_ENABLE, '1');
+
+	configure_xe_cper_tracefs(false);</pre>
    </blockquote>
    The test forces both attributes to '0' at the end. If they were
    enabled before the test, this changes the system state. Should the
    original values be restored instead?
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+	assert_attr_value(XE_CPER_ENABLE, '0');
+
+	/* Verify cper_on_query sysfs attribute can be toggled */
+	configure_xe_cper_on_query(drm_fd, true);
+	assert_attr_value(cper_on_query_path, '1');
+
+	configure_xe_cper_on_query(drm_fd, false);</pre>
    </blockquote>
    ditto.
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">
+	assert_attr_value(cper_on_query_path, '0');
+}
+
 enum xe_err_injection_type {
 	XE_CORE_COMPUTE_UNCORR_ERR_INJ,
 	XE_CORE_COMPUTE_UNCORR_ERR_INJ_POST_RECOVERY_WL,
@@ -570,6 +747,21 @@ static void inject_error(enum xe_err_injection_type injection, struct xe_mmio *m
 	}
 }
 
+enum xe_cper_test {
+	XE_CPER_VALIDATE_TRACEFS_EVENT,
+};
+
+static void run_cper_test(enum xe_cper_test test, int fd)
+{
+	switch (test) {
+	case XE_CPER_VALIDATE_TRACEFS_EVENT:
+		test_cper_validate_tracefs_event(fd);
+		break;
+	default:
+		igt_info(&quot;Invalid CPER test specified\n&quot;);</pre>
    </blockquote>
    <p>Should it use igt_assert_f() or igt_fail() so an invalid test
      value is not silently ignored?</p>
    <p>Regards,<br>
      Soham</p>
    <blockquote type="cite" cite="mid:20261216103500.2583912-2-ravi.kishore.koppuravuri@intel.com">
      <pre wrap="" class="moz-quote-pre">+	}
+}
+
 int igt_main()
 {
 	int fd;
@@ -616,6 +808,10 @@ int igt_main()
 	igt_subtest(&quot;inject_core_compute_corr_error_once&quot;)
 		inject_error(XE_CORE_COMPUTE_CORR_ERR_INJ_ONCE, &amp;mmio, fd);
 
+	igt_describe(&quot;Validate the xe_error_cper tracefs event, its format, and enable toggles.&quot;);
+	igt_subtest(&quot;cper_validate_tracefs_event&quot;)
+		run_cper_test(XE_CPER_VALIDATE_TRACEFS_EVENT, fd);
+
 	igt_fixture() {
 		xe_mmio_access_fini(&amp;mmio);
 		drm_close_driver(fd);
</pre>
    </blockquote>
  </body>
</html>

--------------GyL5J0MWT9mHhl0vu7q08uaf--
