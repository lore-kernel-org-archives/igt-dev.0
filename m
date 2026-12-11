Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B849D606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 22:58:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iDKdBywg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 65CD810E418;
	Fri, 11 Dec 2026 22:58:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 49B9E10E384
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 22:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797029847; x=1828565847;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=UURtnnlbqqt4iH00hqeEpEon7CqKXtwupl7IjaizrGs=;
 b=iDKdBywgbZ2PQ6d3hdO4k+Pqi1mRploGJk8NDc6MhiBCzyl8REXQz3U1
 TUrdYQlcep7jz+NV9Z5P3X0qdKdRX1jZn/uySHI848jMlgMy0zjTTJgXB
 6hIERQnhBrFGLRuQt/4ed8n+KTiI5EP6tvsKtz+RYYv+/t1VAtlzzPjPu
 wH6qH59uG/SDOVANRqlpISiN7z5UU222Y5Ezx78SY8g8WnVAi1xFAdxIY
 ZnMG97AQDfCBCIszipH367nB+d2ZFoy+Y3bvvxlOYqeisApl9E0p/ILQt
 UcL15yo8gru7mIghIlg1vSyvfo1odbbcQXjvi7CCcw1sC1T1+u4WFoQvA Q==;
X-CSE-ConnectionGUID: Ri50Ohq/SHeLAwFEjEEAdA==
X-CSE-MsgGUID: pa3+h0M2RXCu8PSAtmEWfQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5963726"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5963726"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:57:27 -0800
X-CSE-ConnectionGUID: kpdEfM3gShej+r3ckV/KVA==
X-CSE-MsgGUID: BwyRxVrPRw23QnfVfxZz+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15994838"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 14:57:25 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:57:25 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 14:57:25 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.10) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 14:57:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZrPkrB2pT5vHioZ0BCs0NiPZDb4a42ZzJ5j3nFGqIrUkOIwFOAERG7IqNv0f9PmMFcwlL98v0WzLheN8AJBiCkJ23ZPMSrZj7wSUKOYKSyJS52yzsnCg7wyyobdsdvo82oTzhfI/ahLoxr+NXzan42n8e1gVuvEV0cROGaDcuViRGcvHLEuZpOU/ack3CtnK+k+1s2x4q/lXclGyuguacHX7CBl8fluH9lmAC5UFzk6XI8LzW3KD1Drl37waP3F37N33cfs6b+LB04pTNjaKR/yMCKWo0DkDUt23okRPZFt8WfQNJ4jU3hrCNC3haX8k1sLroxLRZAFzcS6qNZgySg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UURtnnlbqqt4iH00hqeEpEon7CqKXtwupl7IjaizrGs=;
 b=uJ8ByaTFl3XHmGpkHdzSow6B3sqXs5pRrKVhEl8zxfUXQ8XPbnuhX9N9CodDSbRh2N850D78VGtBmT9+8BsvcPjneysumzd70n8xUQxirXeJ0uI0rzm8w+HCinfXJzVwnuNdsajGl1hjJ64Iae9T5kx1ZPkJpuAeXoc05tlsdNjL1M0ig7NEqEl2baKy7SeIsgA6t/PZtpS6B8YR0Xonx3TySfT31SbhgRDIUeycTw2ENmc4UDimFc162dHxdFpECoI3nPIs8/nI78pYiGbwWP9t0GyHpYWfqLJBGBPZgi83DrCGKs4pjF/8PF7KiRf9a8g5cGOnmSDwQ5oNtd34uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by SN7PR11MB7041.namprd11.prod.outlook.com (2603:10b6:806:298::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 22:57:17 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 22:57:17 +0000
Message-ID: <c19be2f8-33a4-4ecf-a5d3-c51c76fa057d@intel.com>
Date: Fri, 11 Dec 2026 14:57:15 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] tests/perf_pmu: Fix busy-double-start for GuC backend
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <igt-dev@lists.freedesktop.org>
References: <20261211224814.421381-2-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261211224814.421381-2-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0109.namprd13.prod.outlook.com
 (2603:10b6:a03:2c5::24) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|SN7PR11MB7041:EE_
X-MS-Office365-Filtering-Correlation-Id: 50220fc9-cf73-4a3f-070e-08df57da1a6c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|6133799003|261009223027099003|22082099003|261009221227099003|18002099003|261021121427099003|261021123027099003|56012099006|261022105027099003|261022075727099003|261026121527099003|261102123227099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 3lxxnTIrw02GhvmYlUExP9VxIczoNbhnFZilk2Trri+zDoICo3MezhCYgDAbktXU4k+/z8mHQSnkVrOS4xZCHvHAE+xSPoolA6l502KA/SPzgEbM0bGMAQ/jukyXr8bC01MecmRYIwXX5I2zJS0fevRQ6wximz1oehoJ9HvWRA3XU9zJIu4VlT7QjGL/jxY/F3BxuSiPNqURBPyCNwYkxjOpi3LggVIvVB7EO+yP9kHnieawYFXfPIkZbzRWKcitPG/LDWiNmC4hl5NnAJ5TyEooUTnbjbnzTmgnyrkZR6RoG9+2U2LNgaTAxrU7tPeSjtOeI0zBCNCNAB0a8tV0Bnk1m6FYYNsc/bZHr3xiS4RpmY/Q5i5uCNrnBQQHWV0wWvfZ2bF5JRw0yb7v+qXhsR8mfSciPN7vWQ/FxGj+/mzWbfUIZ3I0hOI2QPMMSC/0pW6K9UPsZRC5TbJ2gPvdEPXwCqOsTq00w0grXyUC0rE+HKDjwUtPJLkR5oVDFTubGlRObwkfjoxwyzOQsH4OwbgFmIquaxKORSGpx76vtIY+p4Xzi4fs+Xg3WMzDCqcaem10qGCB+Xvh2rcy1rqOr8UBr9bvKiNzyQb5VexzeIVjCtRVQVVN0O4K1I3bkNSP
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(22082099003)(261009221227099003)(18002099003)(261021121427099003)(261021123027099003)(56012099006)(261022105027099003)(261022075727099003)(261026121527099003)(261102123227099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NXNFL0hhRXJpbDRpLzREY084MjI1Znc5N3hoWlp2cWZTVTdiRnJGUHZoN0lI?=
 =?utf-8?B?QXltcU82UmdHb3pVTk4wK0FCV3U2bEVJZ3ZqOWcyMUNkVUtxdm9vNHFBbmg1?=
 =?utf-8?B?em9JODZLRHcrNk0yMUxrQnlEU01YcTM1bEJ3MFRIaHRkdGhXNnBaWnMxN1pm?=
 =?utf-8?B?TTJMNC9mcEFWdEc2ZXRBSUEyMGs3VXpVU0xvZk9XYUswOVo3cDkrdzZBMVBa?=
 =?utf-8?B?ODZiakQ0cFBSVjgyUWVQRHZKYTgzcXE0WFhtMkRIdmp0d3hwSmp4eS9mdGtQ?=
 =?utf-8?B?OUNpSGJIRjBQYVAxQjZqc0xaTDZHWXNOQVV0cDh5NkkxZnNDS2F5MG5oNjdy?=
 =?utf-8?B?RHoxZnM0ZzNNNjhQN0xDVG5pdDJaNlY0aUx2SDEyenhUbkZUaXkwT0VOVXJZ?=
 =?utf-8?B?SmNPdU9QZ0MxZHVYeFVLVDJURktPWEFKTWZES2NldEMyL090ckpvc2s5RVZn?=
 =?utf-8?B?TU5UUWZNY0NOVGplVXNrc2J3dHAwZlNQZEY4RjVYZVlXOFZnQXRRMXczbWJY?=
 =?utf-8?B?ejJBMWY2N2tmK0FzWk5ONWNJS3B5SFBVWU03ZE0vYnVoQ3JjTkcxR3gzek04?=
 =?utf-8?B?MEh2TGxieEVGcTYveWxvRjNrMVpXVVcrQmlkZm91KzNDRFpicWJyaW5PMEcv?=
 =?utf-8?B?TXB4cENPRFJRMERsYXc1MytPSVF3ckNJSFBxRFB6V21mdldZS1BhdUY1Nm9u?=
 =?utf-8?B?MDZPQVNPMDZDa1R2ZEFTWFdwWUczcWdybDk0VzVWWFJJQkhoRVFiK09EZkNm?=
 =?utf-8?B?aDRDWFcvVlpRNE1MdnNqRmlJSm5kdmgweUxCRXZ5eWFnbUpFSEp1MVRJYytq?=
 =?utf-8?B?Nko3UmtGRE1NWm11VzNORnNHcSszbmh2cnRtM2h3azVNSlpORmxDTysxMUhO?=
 =?utf-8?B?eFVYQyt5WTNIRkdvTnEvWnNUY28xNTZ4ZVJuT09VMWNjTkw1R2dPMUc2b3Fq?=
 =?utf-8?B?U0xCclBlWUlyNzJXUHd3bGczak9JM1Z5NzNmR3BmYTNmeUJ1WHZiUm5mbElC?=
 =?utf-8?B?dWU4TFh0KzROZlpWYzR5WkszNC9Jc0tIZUlFdUd0b1liV1M5V3NxNVh5c0g0?=
 =?utf-8?B?d3BUQmtIWENaUkJQZXNDZGFPTEpRNUlVeVZpd2JhYitlMTE2NVZEYithcXhs?=
 =?utf-8?B?eUpNTVlueTEwR2x4WkRQVjBIQWZuRzg0bDBhRm9ORVJwTWZMYjlCeTc5Unly?=
 =?utf-8?B?cXlDTVFIeFN3TjlWa0hLeXpZUDVaVlBWMWJPek5Sd3h0bFNSVEl5TGppY1Zk?=
 =?utf-8?B?djNwSVllZVMrN2tOUWpJLzVKY3NxZnB4OUt0bk9vQ2s3QlRtWWMvSTA0bGY3?=
 =?utf-8?B?aFJlUC9VVkpxV2xJTHRFa3ppRkZWZmFpUFlCRUJUblIrMzlWUzlkem5iQlFB?=
 =?utf-8?B?ekEvVGFXSDEzZGtXeStyeCt0bkx6cjR1MFlTcDNhd2lxVnhOc3d2YkRXWkN5?=
 =?utf-8?B?RkptNEM0ZU1WTko2UGluQ2JDSlNOQ2RacUVBV0t0cVMwU2pqSFZ5WGFJcVBw?=
 =?utf-8?B?dEh2U2MvYmYzT0psUzdBdWtvTEorcFBPb1VoNXoyZ3Avamp0bFhsL3hUMzFm?=
 =?utf-8?B?RS9UQXBtK2dxRStTYUNWTFhIQ2JmTEdUQ0pFMTZObkRodU1RMTNWbFFpbmJ2?=
 =?utf-8?B?aEpCdGhnMEhWb2x6RWY1dmtXMElLbTdTNU5INEtSMDJSb1M4NERYNExWOW56?=
 =?utf-8?B?WWJJamQvRFlrMUtKNVdiYnNvb1RJc05vL013M2VuR2l4QzZDWGMxTVJHcWFv?=
 =?utf-8?B?OGRPRjBvZldELzdMRmFQd2lxVUJOdXMybUZyRlovZVJybXBvWDI4T0g5c3h6?=
 =?utf-8?B?SG93c1F3SHJHK20rUXBKM2hsY2p1V2xadkgwQXdFOTF3NTMzUnpLQkpxZlgx?=
 =?utf-8?B?SmVqMFVhMjBkR3RSSTRNcW9mWTlkSzd1QWg5RzYrNXJ2V3JBaXNBVm5DZ0Ew?=
 =?utf-8?B?c05PUjVOTDRlR3p1SXZ5WHRHQ3pEK0NST3pYTHpMY0dJSDNFSGJja0FDeGRj?=
 =?utf-8?B?TUkrZUoxUHQxdTh0bkd0Q1V2SDhCZUJkSld0eUxCV2ZQb0NsZzNzQkZKZUNo?=
 =?utf-8?B?TUVFYVFZanFxQW1oblkwS1pvOXd2NXZ4RVFSeXBVRDE2NSs0Y3p1aS9IZWJL?=
 =?utf-8?B?UnB0L2FBdjcxYkN1RHpoL2tIeFF6dHpJc2xBM2IxTytmQ3UzdHB4K09XUyt0?=
 =?utf-8?B?SVFYcHovaHovRnRCMG5QbzBqTTUrRkhNVXN1QU9uZHpBNlRkMkgyR1JoSkhZ?=
 =?utf-8?B?ZFYzSitqZUFQbjR2Y1dZYlpNSnRNU2R3SFQ5Rm4zdjBlSTIyYnZQTkUzWG5O?=
 =?utf-8?B?RnR0V3NSZWdCNHFZUXpyeVpFNzd3RHZwb0N2Z3lMcTRQSlVaQlZha2JBb2sr?=
 =?utf-8?Q?XQmfa0pYvsJtGfk8=3D?=
X-Exchange-RoutingPolicyChecked: lFU8s8N10afxS0FCzP9RnZCxSJskCU9Xk/KqE9eRsqzgZyhtBvUFV0f11joJkfCG9de2R77Eaoj3GhI2oSTuLOZ8lYlg1Fk3ySdF/qCeQIkh69xyPojIyn+LbcN74wLRFzpjtMUYHIloDu4VDAhvsOHYdsqMn+P8/Z/YlwtDGTKQSKodRHxA0N031Ka7dVEImBvgoHR7ZS3nabU5U+F89YVfnNNifEGBQo+HWjN2M9gJPamv4hPNzLJ7b9cPTmboEKbwTfOZpesNFInaRTnQTe6S+ZZK4uET8gl4Ctz8FIsWQVVTtUydxk+ljxW2rONS3FrRZ2MBxjlPDP2eOas0nw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 50220fc9-cf73-4a3f-070e-08df57da1a6c
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 22:57:17.0863 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PKweA5G3I3HDaMMB9f3JkY7nH9PT/UXwSnWQlbxeWbIVDgvWk+H9LibR9KAdf4DAlwppkXoGL1E/8bYH7juat1gceSZaf+DUd5ijRp1fcPg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB7041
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



On 12/11/2026 2:48 PM, Umesh Nerlige Ramappa wrote:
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
> v2: Use gem_engine_property_scanf/printf instead of opening the engine
>      sysfs directory directly (Daniele)
> ---
>   tests/intel/perf_pmu.c | 30 ++++++++++++++++++++++++++++++
>   1 file changed, 30 insertions(+)
>
> diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
> index 3a7f3410961f..070585f26720 100644
> --- a/tests/intel/perf_pmu.c
> +++ b/tests/intel/perf_pmu.c
> @@ -405,6 +405,20 @@ busy_start(int gem_fd, const intel_ctx_t *ctx,
>   	gem_quiescent_gpu(gem_fd);
>   }
>   
> +static void set_timeslice(int fd, const char *engine, unsigned int value)
> +{
> +	unsigned int delay;
> +
> +	igt_debug("setting timeslice to %u ms\n", value);
> +	igt_assert_lt(0, gem_engine_property_printf(fd, engine,
> +						    "timeslice_duration_ms",
> +						    "%u", value));
> +	igt_assert_eq(gem_engine_property_scanf(fd, engine,
> +						"timeslice_duration_ms",
> +						"%u", &delay), 1);
> +	igt_assert_eq(delay, value);
> +}
> +
>   /*
>    * This test has a potentially low rate of catching the issue it is trying to
>    * catch. Or in other words, quite high rate of false negative successes. We
> @@ -420,6 +434,19 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
>   	const intel_ctx_t *tmp_ctx;
>   	int fd;
>   	uint64_t ahnd = get_reloc_ahnd(gem_fd, ctx->id), ahndN;
> +	unsigned int saved;
> +
> +	/*
> +	 * Set a larger timeslice to minimize the engine busyness differences
> +	 * due to context switch times
> +	 */
> +	if (gem_using_guc_submission(gem_fd)) {
> +		igt_require(gem_engine_property_scanf(gem_fd, e->name,
> +						      "timeslice_duration_ms",
> +						      "%u", &saved) == 1);
> +		igt_debug("initial timeslice %u ms\n", saved);
> +		set_timeslice(gem_fd, e->name, 10);
> +	}
>   
>   	tmp_ctx = intel_ctx_create(gem_fd, &ctx->cfg);
>   	ahndN = get_reloc_ahnd(gem_fd, tmp_ctx->id);
> @@ -474,6 +501,9 @@ busy_double_start(int gem_fd, const intel_ctx_t *ctx,
>   	put_ahnd(ahnd);
>   	put_ahnd(ahndN);
>   
> +	if (gem_using_guc_submission(gem_fd))
> +		set_timeslice(gem_fd, e->name, saved);

I didn't consider it when reviewing v1, but it might be better to move 
this to an exit handler so it always executes even if we assert out. 
However, AFAICS we don't have any asserts between the save and this 
restore, so not a blocking issue.

Reviewed-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Daniele

> +
>   	assert_within_epsilon(val, ts[1] - ts[0], tolerance);
>   	igt_assert_eq(val2, 0);
>   

