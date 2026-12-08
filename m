Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22585606A33F
	for <igt-dev@archiver.kernel.org>; Tue,  8 Dec 2026 20:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nv23JipH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C275910E128;
	Tue,  8 Dec 2026 20:33:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C598C10E128
 for <igt-dev@lists.freedesktop.org>; Tue,  8 Dec 2026 20:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796761966; x=1828297966;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=NUuKE9QQWd8pNue/Xdg4pZdR432GzW40J2RSUowfpdw=;
 b=Nv23JipHUwykICcQBSrgb+HYTdPESk+gwVNj70FYAErDQNWuBrNOC7+x
 OYXRnFK8YovyClduAPzcZpe70HpzjQZPDTfq0EByuncvDclr6byoLGncD
 uvvUJ3n4wen900hbInolaKao4ZiJIQWn/XX9AYvsDoIY4MCccZG+3uWTn
 Rye5Yxp8huD8t7DO2Crm6euQna161Q/cEllyrrsz90VAruD7fn9BH48Lc
 MweYzvpiJK9SafuheT9VmRCqE6k1o/8kQ9c+9NHKw1jvj+TArRNO8mkrs
 dWYgcxyxya6B5l67Fc2hRcUDgBOMOM3TE+h2GrQYVr3SQsT3AyYeBqNzx w==;
X-CSE-ConnectionGUID: gd4Bax3sTvadqz9Gt9nmYA==
X-CSE-MsgGUID: p/2FBHMqQhW8DIpj2CxibA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5645368"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5645368"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 12:32:45 -0800
X-CSE-ConnectionGUID: ongVV9rnS9yMNnJIfetCSA==
X-CSE-MsgGUID: ut3QnQSoSZWOJ8ict14ceQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15116396"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 12:32:45 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 12:32:44 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 12:32:44 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.20) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 12:32:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aW0+AIzTETrrv1UO2deutC7/FA8EXhv+uXGxX345f9nr5HW27kmVO7ohrOuPQvt2+BlS5t6/LA9MM8q1YaMzVulKmuHN4hB1cTKUpBDbWsinDtNFVGUr8l5FSesHc3lFgK/F57iMww1JzMYNZRf3bvx55tsr2mU73z1KdoI0YZLwKjk60OM+qBpe9gYY8mMq06zaJObyyyA3n7Z5p/DpVmnqrhDVOR/MwEaroqsd00zbORSpmc84CQa7q1JXNKNhUN00IrdydxDH4B1VaUQ7v+8EuxSPF6YTxeEbNKqKFN1F2mybCXlihCp1lsVy1VEpEUuc9f6DUTEBjmQFxX5W5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NUuKE9QQWd8pNue/Xdg4pZdR432GzW40J2RSUowfpdw=;
 b=IIQJPaihh+W6pgKgowI/N5VHAtcEUxGIFl1lk9jMVYI1E1XCmhEdrcMc0w08JRZAL8E1kOQEyU7AsV2ZChAcW9dApKWjX7ieCOHmEJZa0pdY+9DYV4zl7dBWeypFX5mCBYqmJtGSmqoNvErCvKNN+Xqtn0wGUxsYVxeDxy/E0U6HtoE9JznwWIlQGgq2q353ateTWOuMp/k2NrN4skLLtyxHPdKVt23wFOtwxYBLi/P//fhIYBYv4mtj+gAmxLFB/t8pqmEqWRaER5cU0RBHHhRLoTaFZ77DqohctiLkOm1uNxRdkUgue8tPocu3VP1RZcddwytije4FlJ05RulXLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MW4PR11MB6571.namprd11.prod.outlook.com (2603:10b6:303:1e2::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 20:32:39 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Tue, 8 Dec 2026
 20:32:39 +0000
Date: Tue, 8 Dec 2026 12:32:37 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
CC: <igt-dev@lists.freedesktop.org>
Subject: Re: [PATCH v2] tests/intel/xe_defrag: Exercise the Xe
 page-defragmentation worker
Message-ID: <axhpZXXsOBfWdS0e@gsse-cloud1.jf.intel.com>
References: <20261204002254.4185509-1-matthew.brost@intel.com>
 <55jjlu2ypid2grl7x444rv66aw3duyihzvlujtuw5yvihi5ki2@2lnkwdlrvtxj>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <55jjlu2ypid2grl7x444rv66aw3duyihzvlujtuw5yvihi5ki2@2lnkwdlrvtxj>
X-ClientProxiedBy: MW4PR03CA0134.namprd03.prod.outlook.com
 (2603:10b6:303:8c::19) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MW4PR11MB6571:EE_
X-MS-Office365-Filtering-Correlation-Id: 08680c9c-6c62-4583-b7f1-08df556a66c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|10067099003|260925021911599003|261102123227099003|260925022911599003|260925021311599003|56012099006|261026121527099003|261022113327099003|261026140227099003|261022105027099003|261028144727099003|261022075727099003|261009221227099003|261021135927099003|261021123027099003|261021121427099003|261009223327099003|261009220027099003|261009221727099003|261009223027099003|11063799006|4143699003|5023799004|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: udlwAh34hGzKmYYIjA7DMZcQLdivFeAGMf0GP2CdVJVCytyZyT9ft5n+vfpamqsD8HceAvJIORv+rCqHa0GILfo4nUuOp1o1DMTz7mDDw10F9nAk8/JBEeDyms51U4jnvfP6SFGQdfRVsHkgU5fVawBIwLsTegNBK+j1rjDZseTWJolXKc2FMGMbhrPMH9qxNZPX86swdRtDe33vpNObjaHPaV5lWlAVVFvQPUN34B4bCL3VxNupqJ+z9ONWGjkLHkH84r/juHQ4dGcqXI7XBiHWRmtDuzXiG9WrhO1HXi9SlAEyizHpps2PxEMPcIjzyQzv20bIn8XxPLFHsRj3mrE480y7S6RfnhyKwgOQMhvsag+cQHY/YyVJFZ5kVu2QWcxlJzf5AnAMU3nqOh980aEcR17txCEBe+gvywsXYrwTOiAtx7+DGLGqFTerHhRJmUUiN0bdOK+VjEro00qPtSahB8dmsjKVXQVmdHWIx2d/sG0PaXBZGNG1dqUJSSKGbLPb8WN/R6qqxbIMYnC09Q7SFzACwCH3VYe1Ug4esxuPZsjzdmrD5I2o+1etvS5z26wFeMVhuo4cjqXEC/GvZpTGdBQWWGorIh1/cM15QBORrf3bu/HZIqARiL/Hn1CSNq48ymEQ+8XQkWGgFIHqT7ajXuDPAPzAhznidGei3MQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(10067099003)(260925021911599003)(261102123227099003)(260925022911599003)(260925021311599003)(56012099006)(261026121527099003)(261022113327099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261009221227099003)(261021135927099003)(261021123027099003)(261021121427099003)(261009223327099003)(261009220027099003)(261009221727099003)(261009223027099003)(11063799006)(4143699003)(5023799004)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REhYN0hVU3h4UWdjaWliRklvbmlUUTU1bDV1RXZ1Vk45dlFmRnE1Wm5ZUWN0?=
 =?utf-8?B?NDB0a2JCcC9Id0R3enpVakt6UmZvOGM4R0xhMCtubnZyU0RTcWozQWdQRW9I?=
 =?utf-8?B?TWtha1NWVWdWdFJia1RTcFBvTlNidzZhOU51ZUFPTFFtaXp5Y0RIN0JxVDhU?=
 =?utf-8?B?ZHd4UVQveGlLeUNtVDVNVXBodHY0M0dnNDhXbVZaWjVLR253U3dZcW4wckxw?=
 =?utf-8?B?QUdxMGh1dEZtNGhNbUkzZjY3ak1SVHFPSnViZTAxcTFEMDd2ZkY1YXJzUDc5?=
 =?utf-8?B?VDhKdy9oSlVYYTFsRnFiMGRmQis2eTg3WTBzeWdQQkpyVkl3NVZ4Z2NjKzJG?=
 =?utf-8?B?RnhWRWZCQndlOXdpem9Oc2JYT0Q2M014NDM0d2tZSVhhMVBuK3hNbjBIY0g0?=
 =?utf-8?B?OVJ4dVk5dUNyVXFCTzFhVTZKa0E5d2NCd1NkcFIybTNiSFg2UzNQQnVTMEF1?=
 =?utf-8?B?bkJYMDcvRTBYY0ZvM2p6S3lnd1psOFowR0R1Z1M4RW9tK2RhOWNNV0Frckk5?=
 =?utf-8?B?UngyQU4rQlBTRzVSQytPU3JHWDlQR3JrbENKdy9ONkRQMm9VVzJNR0tENVQr?=
 =?utf-8?B?OVdxcHlGaDA3YXU5Mkoxbnd6ejdVb2ZEeDQwc1J4cUlNSTRBcVM5Z2ZqcENk?=
 =?utf-8?B?MFFDeFg2dXQwaWZRdTI0STdLR3hEYnVMWmVjU0dnSElhQU5DUHVNTG5tQ0l1?=
 =?utf-8?B?TUJVZ1V1SCtYWmgwTlVtemFiVkJTM1ZSa3NjRFNCRVBzU1FRbzlMK2g3aTht?=
 =?utf-8?B?K2JobE53N3dyR2Z2T25qb2dWUW9YZW1hVVl5WUdUWHJCOW1lT29KYURJYVlS?=
 =?utf-8?B?OHNOTW1kTEtmdk02WGM0UU9GMVBsUHpQT2ZVcUVuSG4yUU1WUlFMTVpkTUVj?=
 =?utf-8?B?WWEweXNoTTFHc3ExSUg4U2VGU1Uwckk5MTB5aGpsdUx6bUhjd2cvbXhWODRK?=
 =?utf-8?B?bGZPNzF3d0gzUEt5NmllcE92N2VqQ0J6MlZMOVBPTkNmNVZOT1l0dGNkdExW?=
 =?utf-8?B?eC8wajNMcWpBVXA1OXpZclpvSzRWaGZuYW9UaU52cGZPOWg0WUxIemdVTHJJ?=
 =?utf-8?B?Rk1IMXpXZUx4RTNwNEZYM3hVL2Z5ekZBTSszYzhjYVk1VzFuRjJTVXpuWS9p?=
 =?utf-8?B?eVovbVlGY1J4UG8rcDVHcWpHWVFWY1J3NlJOSEsrSGlCK1g5QXFENEJHQ21V?=
 =?utf-8?B?M0Z1NVd0VFUvZE9PNHdJbllVWE1SV3lSRzdhQUtUVFROT2d3K1VDRTBJQS9n?=
 =?utf-8?B?MGdaVU9uR3lHcDgwRi8zRWVRTU4rdGNuOEcyYUJsd1BtQnRTRGpTcjA0S2dZ?=
 =?utf-8?B?R0pNMG0vYzd0eHIrNGgxYlBBbVVOdDg1bWo5ZlpmNnlEaHFhNEZpVzF4V1RO?=
 =?utf-8?B?SFFZMnBiQWRGQ0RSUGhyQ2E1QUJCTzF0TUxMcUhKNG1IQmM0cGZ3VzBhSGZp?=
 =?utf-8?B?RGhpWEdJY0o3Vkg0Y0NQUXhydWxoS2kvVUVkakJaZE5pSy8vTlZiWFV1Ui9N?=
 =?utf-8?B?c0VLTEk5U2dKaXFKUkI2Y3Z3ZHFDYzgxRnRsbmEzY2JHWE82b2p2cmJmcm9T?=
 =?utf-8?B?U09YV00vclhhcVFBalFpeDM0c1VkQm9oRHRNZkU3U3owWlVJRnRNK2R2dnR4?=
 =?utf-8?B?Y0tnWnFNUHk1ZHpJNFFqdVZzTVhTRzRhbmRINmZzaDl4b21BMWozSG01MFZQ?=
 =?utf-8?B?UC9DZUtHVXpYQ2ZKN2xueUxnSFhwcVgySi9OVzNOY2tIQUp1bTVrVXJMYVE1?=
 =?utf-8?B?cFVtMzRVQXhDL0M5d2wwUENHSXFVSEFNYXZkWi9RWkhCT2Z0aU00a3FRaWZZ?=
 =?utf-8?B?eTROYkdvQ0czYk5lVS93STk4czJKNVBTL0JoVG5ndkR1Tlg4Mk4xTTh2YW5r?=
 =?utf-8?B?Y2VkVjdOV05CZEpvUUVEbStMVFdwS2V5SSsvMUdRN0ZpN0F1NXUveWljNlJj?=
 =?utf-8?B?dmp2eXFMR0FGcThTN3QxeEFsOEwvV3Yvdk12c3pOQ05lVHVvL3JiTjIweFdm?=
 =?utf-8?B?R1Z3Ti93V3RRVTZ1WHpVSnI5VXYyR0pJMWRrakpwVTVnMnJoUnphaExLeUN1?=
 =?utf-8?B?Z3gzb0VBSTIrMkF0dmxRdDZLSUpyVUxkMjFrVGxCcjlBRlVldmh3SHF0bHJy?=
 =?utf-8?B?WnhGSUpaOFBJemFoWkJOMFJTUXdJZWoyaCsyeldLcllmNnhMcEoxSklBS3lQ?=
 =?utf-8?B?UHRUdEJzMVpqTmJuc1pWK1FyRHo3U2hQYXlkdmhEcTViQVZCcXFSaFhhUXlM?=
 =?utf-8?B?UG1XYjFHRlRaVndpNFc2YU1BeTNtMzNvbjNDSGJQRTAxKzN3cFQzdVhnZWZw?=
 =?utf-8?B?SG40ZjVkaGVPdzdITXZFbTFUQ0dQdkpJL3JwTHJOQ1d1b0NPa0FQdz09?=
X-Exchange-RoutingPolicyChecked: CQyUTgLY/83rl+/f8cXt7WwxC3WVctoBoP9D6uHk83yGIoLfXUYRWBliFtt2LVBHfQJ9nlSQ08+L+wgRMWA0vvEucCzfEg/NRwDTxEodnWUNWL4r8t0kDxZTs7yG/YT1xJdS2FH6Vu59Bb5xfjeITI86ZVGwVuLbQ4DoYdwCBtaEei8Pw4h4FSdHBMaOf1Hl3coyaFGaTEwZfy2kAPmvJP+XGuv5X1QeTc84ZdycV+3IN5FC1HM8mI756PqjdJa1tUTlno4Fx2atonQ/SXkGWdbeghcXbITqxU3R2He9EI05tnp1hWyZ66xvSgrenu10KQN3Nfau8NoGB/WomEQLMA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 08680c9c-6c62-4583-b7f1-08df556a66c4
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 20:32:39.0900 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iUXdZf0zL44g5xz+9qO5vyeYDdVMzju19OW7frOecPaB7OFPSnbGOaTjaBHiwCAvTS6L1Z8TFZgV7LDiRro9+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB6571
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 11:23:15AM +0100, Zbigniew Kempczyński wrote:
> On Thu, Dec 03, 2026 at 04:22:54PM -0800, Matthew Brost wrote:
> > Add an IGT test that drives the Xe background page-defragmentation
> > worker under realistic memory pressure and validates data integrity
> > across the moves it performs.
> > 
> > A pool of continuously running, *non-GPU* fragmentation threads churns
> > anonymous mmap()s and temporary-file page cache to drain the high-order
> > (2M) free lists, mimicking a busy system doing ordinary CPU work. The
> > pool sizes itself off /proc/meminfo (MemAvailable), targeting and
> > holding a large fraction (75%) of currently available system memory
> > split across a scaled number of threads. GPU workers are only started
> > once the pool has reached most (85%) of its target, so the system is
> > already mostly fragmented rather than racing the pool. On top of that,
> > the TTM beneficial-order fault-injection knob is used to
> > deterministically force system BOs to be backed at a sub-optimal page
> > order, which is what places them on the driver's defrag list.
> > 
> > The GPU workload creates a set of variously sized system-memory BOs
> > (several deliberately not aligned to the 2M beneficial order), binds
> > them, patterns them from the CPU, and issues blitter copies. Where the
> > platform supports it (gen>=20, flat-CCS enabled, no discrete vram - the
> > same criteria tests/intel/xe_ccs.c uses for a system-memory-backed
> > compressed surface), the copy is routed through a genuinely
> > GPU-compressed intermediate buffer (SRC -> compressed MID -> DST), with
> > a second batch buffer for the MID -> DST stage so the two back-to-back
> > submissions don't race over one reused batch. This puts objects with
> > real CCS aux data onto the defrag list, falling back to a direct blit
> > where compression isn't available. Data integrity is verified
> > immediately and again after the defrag worker has had a chance to
> > re-back (move + copy) the objects at the beneficial order. A
> > controller thread toggles fault injection, pauses fragmentation, lets
> > the system settle, and reads the GT defrag stats. The blitter copy
> > honours blt_uses_extended_block_copy().
> > 
> > Threads sharing a VM also share that VM's (VM-keyed) allocator handle,
> > owned by the parent so the shared bind tracking outlives every
> > worker's GPU work. A sharded allocator binds asynchronously, so a peer
> > thread could allocate and map against not-yet-bound shared state. Add
> > an INTEL_ALLOCATOR_OPEN_FLAG_SYNC_BIND open flag (via new
> > intel_allocator_open_full_flags() / intel_allocator_open_vm_full_flags()
> > variants, leaving the existing helpers untouched) that makes
> > intel_allocator_bind() wait on the bind fence-out while still holding
> > the shared bind lock. The shared-VM subtests use it.
> > 
> > Per-fd workers and an idle/active residency A/B: the xe shrinker can
> > spend enormous effort backing up and immediately restoring the same
> > objects without making progress. On a Chrome workload the GPU process
> > holds a single VM carrying the whole working set, so every exec
> > revalidates the entire bound set and eviction is undone as fast as it
> > happens (measured: one client at 3.02 GiB / 100% residency, 11004 MiB
> > backed up and 10999 MiB read straight back). F_SEPARATE_FD gives each
> > worker its own device fd, and therefore its own VM, GEM handle space
> > and xe_file accounting - the shape a Vulkan application gets per
> > VkDevice. F_IDLE_WORKERS then splits the pool after warmup: odd
> > workers stop submitting (and don't touch their objects from the CPU)
> > while the rest keep exec'ing under sustained pressure, and residency
> > is sampled per worker from fdinfo. Over 12 runs per arm the shared-VM
> > arm never dropped below a 1.0000 resident/total ratio, while the
> > separate-fd arm reached 0.0020 on its idle workers with active
> > workers pinned at 1.0000. The separate-fd arm is intermittent, so the
> > window is tunable via XE_DEFRAG_IDLE_MS.
> > 
> > Suspend/resume: to model a laptop lid close + open while the defrag
> > worker is busy, the suspend variants lift fault injection and pause
> > fragmentation (exactly when the worker starts re-backing the queued
> > objects), wait a short lead (XE_DEFRAG_SUSPEND_LEAD_MS, default 10ms),
> > and put the system through s2idle (the lid-close path on S0ix
> > platforms such as PTL), S3 (deep), or S4 via the device freeze/thaw
> > path (SUSPEND_TEST_DEVICES, as xe_pm does, which needs
> > CONFIG_PM_DEBUG). If defrag work was still outstanding at suspend
> > time, defrag_success_count must advance after resume; the workers then
> > verify every object's contents and GPU usability as usual. Suspend
> > preconditions (s2idle / deep S3 / hibernation + swap + pm_test) are
> > checked before any thread starts, so a skip can't strand workers
> > parked on a barrier.
> > 
> > Subtests:
> > 
> >   * fault-single                 - single threaded baseline
> >   * fault-threads-shared-vm      - many threads sharing one VM
> >   * fault-threads-separate-vm    - many threads, a VM each
> >   * fault-threads-separate-fd    - many threads, an fd + VM each
> >   * fault-processes              - many processes, independent fd + VM
> >   * fragment-threads-shared-vm   - no fault injection; rely solely on
> >                                    the fragmentation pool
> >   * fragment-threads-separate-fd - as above, an fd + VM per thread
> >   * fragment-threads-idle-{shared-vm,separate-fd}
> >                                  - idle/active residency A/B
> >   * fault-threads-suspend-{s2idle,s3,s4}
> >                                  - suspend/resume mid-defrag
> > 
> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > ---
> >  lib/intel_allocator.c   |   72 +-
> >  lib/intel_allocator.h   |   22 +
> >  tests/intel/xe_defrag.c | 1444 +++++++++++++++++++++++++++++++++++++++
> >  tests/meson.build       |    1 +
> >  4 files changed, 1534 insertions(+), 5 deletions(-)
> >  create mode 100644 tests/intel/xe_defrag.c
> > 
> > diff --git a/lib/intel_allocator.c b/lib/intel_allocator.c
> > index 55728057a0..dd88a6efe2 100644
> > --- a/lib/intel_allocator.c
> > +++ b/lib/intel_allocator.c
> > @@ -14,6 +14,7 @@
> >  #include <unistd.h>
> >  #include "igt.h"
> >  #include "igt_map.h"
> > +#include "igt_syncobj.h"
> >  #include "intel_allocator.h"
> >  #include "intel_allocator_msgchannel.h"
> >  #include "intel_pat.h"
> > @@ -81,6 +82,7 @@ struct ahnd_info {
> >  	enum intel_driver driver;
> >  	struct igt_map *bind_map;
> >  	pthread_mutex_t bind_map_mutex;
> > +	bool sync_bind;
> >  };
> >  
> >  enum allocator_bind_op {
> > @@ -904,7 +906,7 @@ void intel_allocator_multiprocess_stop(void)
> >  	}
> >  }
> >  
> > -static void track_ahnd(int fd, uint64_t ahnd, uint32_t vm)
> > +static void track_ahnd(int fd, uint64_t ahnd, uint32_t vm, bool sync_bind)
> >  {
> >  	struct ahnd_info *ainfo;
> >  
> > @@ -917,6 +919,7 @@ static void track_ahnd(int fd, uint64_t ahnd, uint32_t vm)
> >  		ainfo->vm = vm;
> >  		ainfo->driver = get_intel_driver(fd);
> >  		ainfo->bind_map = igt_map_create(igt_map_hash_32, igt_map_equal_32);
> > +		ainfo->sync_bind = sync_bind;
> >  		pthread_mutex_init(&ainfo->bind_map_mutex, NULL);
> >  		bind_debug("[TRACK AHND] pid: %d, tid: %d, create <fd: %d, "
> >  			   "ahnd: %llx, vm: %u, driver: %d, ahnd_map: %p, bind_map: %p>\n",
> > @@ -948,7 +951,8 @@ static uint64_t __intel_allocator_open_full(int fd, uint32_t ctx,
> >  					    uint64_t start, uint64_t end,
> >  					    uint8_t allocator_type,
> >  					    enum allocator_strategy strategy,
> > -					    uint64_t default_alignment)
> > +					    uint64_t default_alignment,
> > +					    bool sync_bind)
> >  {
> >  	struct alloc_req req = { .request_type = REQ_OPEN,
> >  				 .open.fd = fd,
> > @@ -1005,7 +1009,7 @@ static uint64_t __intel_allocator_open_full(int fd, uint32_t ctx,
> >  	 * Igts mostly uses ctx as id when opening the allocator (i915 legacy).
> >  	 * If ctx is passed let's use it as an vm id, otherwise use vm.
> >  	 */
> > -	track_ahnd(fd, resp.open.allocator_handle, ctx ?: vm);
> > +	track_ahnd(fd, resp.open.allocator_handle, ctx ?: vm, sync_bind);
> >  
> >  	return resp.open.allocator_handle;
> >  }
> > @@ -1051,7 +1055,38 @@ uint64_t intel_allocator_open_full(int fd, uint32_t ctx,
> >  {
> >  	return __intel_allocator_open_full(fd, ctx, 0, start, end,
> >  					   allocator_type, strategy,
> > -					   default_alignment);
> > +					   default_alignment, false);
> > +}
> > +
> > +/**
> > + * intel_allocator_open_full_flags:
> > + * @fd: i915 or xe descriptor
> > + * @ctx: context
> > + * @start: address of the beginning
> > + * @end: address of the end
> > + * @allocator_type: one of INTEL_ALLOCATOR_* define
> > + * @strategy: passed to the allocator to define the strategy
> > + * @default_alignment: default objects alignment, 0 for a safe value
> > + * @flags: INTEL_ALLOCATOR_OPEN_FLAG_* bits
> > + *
> > + * As intel_allocator_open_full(), additionally taking allocator open
> > + * flags. See INTEL_ALLOCATOR_OPEN_FLAG_SYNC_BIND for the semantics of a
> > + * synchronous binding allocator.
> > + *
> > + * Returns: unique handle to the currently opened allocator.
> > + */
> > +uint64_t intel_allocator_open_full_flags(int fd, uint32_t ctx,
> > +					 uint64_t start, uint64_t end,
> > +					 uint8_t allocator_type,
> > +					 enum allocator_strategy strategy,
> > +					 uint64_t default_alignment,
> > +					 uint32_t flags)
> > +{
> > +	bool sync_bind = flags & INTEL_ALLOCATOR_OPEN_FLAG_SYNC_BIND;
> > +
> > +	return __intel_allocator_open_full(fd, ctx, 0, start, end,
> > +					   allocator_type, strategy,
> > +					   default_alignment, sync_bind);
> >  }
> >  
> >  uint64_t intel_allocator_open_vm_full(int fd, uint32_t vm,
> > @@ -1063,7 +1098,22 @@ uint64_t intel_allocator_open_vm_full(int fd, uint32_t vm,
> >  	igt_assert(vm != 0);
> >  	return __intel_allocator_open_full(fd, 0, vm, start, end,
> >  					   allocator_type, strategy,
> > -					   default_alignment);
> > +					   default_alignment, false);
> > +}
> > +
> > +uint64_t intel_allocator_open_vm_full_flags(int fd, uint32_t vm,
> > +					    uint64_t start, uint64_t end,
> > +					    uint8_t allocator_type,
> > +					    enum allocator_strategy strategy,
> > +					    uint64_t default_alignment,
> > +					    uint32_t flags)
> > +{
> > +	bool sync_bind = flags & INTEL_ALLOCATOR_OPEN_FLAG_SYNC_BIND;
> > +
> > +	igt_assert(vm != 0);
> > +	return __intel_allocator_open_full(fd, 0, vm, start, end,
> > +					   allocator_type, strategy,
> > +					   default_alignment, sync_bind);
> >  }
> >  
> >  /**
> > @@ -1563,6 +1613,18 @@ static void __xe_op_bind(struct ahnd_info *ainfo, uint32_t sync_in, uint32_t syn
> >  
> >  	xe_bind_unbind_async(ainfo->fd, ainfo->vm, 0, &obj_list, sync_in, sync_out);
> >  
> > +	/*
> > +	 * For a synchronous-bind allocator the caller pipelines through
> > +	 * @sync_out, but the shared (e.g. VM-keyed) allocator state must not be
> > +	 * observed by another thread until this bind has actually landed. Wait
> > +	 * on @sync_out while still holding @bind_map_mutex so the bind is fully
> > +	 * serialized under the shared lock. When @sync_out is 0 the bind was
> > +	 * already waited on synchronously by xe_bind_unbind_async().
> > +	 */
> > +	if (ainfo->sync_bind && sync_out)
> > +		igt_assert_eq(syncobj_wait_err(ainfo->fd, &sync_out, 1,
> > +					       INT64_MAX, 0), 0);
> > +
> 
> Ok, so you're handling the case where sync_out comes from the outside,
> but you need to sync wait under the mutex. It is good to me, but may
> you split allocator change to separate patch?
> 

Sure, so just split lib/intel_allocator.* changes into a stand alone patch?

Matt

> --
> Zbigniew
> 
> 
> >  	pthread_mutex_unlock(&ainfo->bind_map_mutex);
> >  
> >  	igt_list_for_each_entry_safe(entry, tmp, &obj_list, link) {
> > diff --git a/lib/intel_allocator.h b/lib/intel_allocator.h
> > index 9cd83ea270..4887b9707a 100644
> > --- a/lib/intel_allocator.h
> > +++ b/lib/intel_allocator.h
> > @@ -175,12 +175,24 @@ uint64_t intel_allocator_open_full(int fd, uint32_t ctx,
> >  				   uint8_t allocator_type,
> >  				   enum allocator_strategy strategy,
> >  				   uint64_t default_alignment);
> > +uint64_t intel_allocator_open_full_flags(int fd, uint32_t ctx,
> > +					 uint64_t start, uint64_t end,
> > +					 uint8_t allocator_type,
> > +					 enum allocator_strategy strategy,
> > +					 uint64_t default_alignment,
> > +					 uint32_t flags);
> >  uint64_t intel_allocator_open_vm(int fd, uint32_t vm, uint8_t allocator_type);
> >  uint64_t intel_allocator_open_vm_full(int fd, uint32_t vm,
> >  				      uint64_t start, uint64_t end,
> >  				      uint8_t allocator_type,
> >  				      enum allocator_strategy strategy,
> >  				      uint64_t default_alignment);
> > +uint64_t intel_allocator_open_vm_full_flags(int fd, uint32_t vm,
> > +					    uint64_t start, uint64_t end,
> > +					    uint8_t allocator_type,
> > +					    enum allocator_strategy strategy,
> > +					    uint64_t default_alignment,
> > +					    uint32_t flags);
> >  
> >  bool intel_allocator_close(uint64_t allocator_handle);
> >  void intel_allocator_get_address_range(uint64_t allocator_handle,
> > @@ -218,6 +230,16 @@ void intel_allocator_bind(uint64_t allocator_handle,
> >  #define INTEL_ALLOCATOR_RELOC  1
> >  #define INTEL_ALLOCATOR_SIMPLE 2
> >  
> > +/*
> > + * Allocator open flags (intel_allocator_open_*_flags).
> > + *
> > + * INTEL_ALLOCATOR_OPEN_FLAG_SYNC_BIND: make intel_allocator_bind() wait on
> > + * @sync_out before dropping the allocator's shared bind lock, so a bind on a
> > + * shared (e.g. VM-keyed) allocator is fully landed before another thread can
> > + * observe the updated allocator state. Xe only.
> > + */
> > +#define INTEL_ALLOCATOR_OPEN_FLAG_SYNC_BIND (1u << 0)
> > +
> >  #define GEN8_GTT_ADDRESS_WIDTH 48
> >  
> >  static inline uint64_t CANONICAL(uint64_t offset)
> > diff --git a/tests/intel/xe_defrag.c b/tests/intel/xe_defrag.c
> > new file mode 100644
> > index 0000000000..0dfb8fc56f
> > --- /dev/null
> > +++ b/tests/intel/xe_defrag.c
> > @@ -0,0 +1,1444 @@
> > +// SPDX-License-Identifier: MIT
> > +/*
> > + * Copyright © 2026 Intel Corporation
> > + */
> > +
> > +/**
> > + * TEST: Exercise the Xe page-defragmentation worker
> > + * Category: Core
> > + * Mega feature: General Core features
> > + * Sub-category: memory management tests
> > + * Functionality: page defragmentation
> > + * GPU: LNL, PTL, NVL
> > + * Description:
> > + *	Drives the Xe background defragmentation worker under memory pressure.
> > + *
> > + *	A pool of continuously running, *non-GPU* fragmentation threads churns
> > + *	anonymous mmap()s and temporary-file page cache so that the high-order
> > + *	(2M) free lists get drained, mimicking a busy system doing ordinary CPU
> > + *	work. The pool sizes itself off /proc/meminfo so it targets and holds a
> > + *	large fraction of currently available system memory, and the workload
> > + *	is given a head start to mostly fragment memory *before* any GPU
> > + *	worker threads/processes are spun up. On top of that, the TTM
> > + *	beneficial-order fault injection knob is used to deterministically
> > + *	force system BOs to be backed at a sub-optimal page order, which is
> > + *	exactly what puts them onto the driver's defrag list.
> > + *
> > + *	The GPU workload then creates a set of variously sized system-memory BOs
> > + *	(several deliberately not aligned to the 2M beneficial order), binds
> > + *	them, patterns them from the CPU, and issues blitter copy commands.
> > + *	Where the platform supports it, the copy is routed through a genuinely
> > + *	GPU-compressed intermediate buffer (SRC -> compressed MID -> DST)
> > + *	instead of a plain SRC -> DST blit, so the objects on the defrag list
> > + *	include ones with real CCS aux data attached, not just plain linear
> > + *	allocations. The test verifies data integrity both immediately and
> > + *	again after the defrag worker has had a chance to re-back (move +
> > + *	copy) the objects at the beneficial order.  The GPU section scales
> > + *	from a single thread, to many threads (sharing a VM or with a VM
> > + *	each), to many processes. Suspend variants put the system through
> > + *	S3/S4 while the defrag worker is mid-flight and check it picks up
> > + *	where it left off.
> > + */
> > +
> > +#include <fcntl.h>
> > +#include <pthread.h>
> > +#include <stdatomic.h>
> > +#include <stdio.h>
> > +#include <string.h>
> > +#include <sys/mman.h>
> > +#include <sys/stat.h>
> > +#include <unistd.h>
> > +
> > +#include "igt.h"
> > +#include "igt_drm_fdinfo.h"
> > +#include "igt_syncobj.h"
> > +#include "igt_sysfs.h"
> > +#include "intel_blt.h"
> > +#include "lib/intel_cmds_info.h"
> > +#include "lib/intel_mocs.h"
> > +#include "lib/intel_pat.h"
> > +#include "xe_drm.h"
> > +
> > +#include "xe/xe_gt.h"
> > +#include "xe/xe_ioctl.h"
> > +#include "xe/xe_query.h"
> > +
> > +/* Xe device beneficial order is 2M; a page is 4K. */
> > +#define DEFRAG_PAGE_SIZE	SZ_4K
> > +#define DEFRAG_BENEFICIAL_SIZE	SZ_2M
> > +#define DEFRAG_PAGES_PER_2M	(DEFRAG_BENEFICIAL_SIZE / DEFRAG_PAGE_SIZE)
> > +
> > +/* blitter surface geometry: 4K pitch, 32bpp -> 1024 dwords wide, height in pages */
> > +#define DEFRAG_BPP		32
> > +#define DEFRAG_WIDTH_DW		(DEFRAG_PAGE_SIZE / (DEFRAG_BPP / 8))
> > +
> > +/* Worker workload tuning. */
> > +#define DEFRAG_WARMUP_ROUNDS	3
> > +#define DEFRAG_WARMUP_ROUND_MS	20
> > +#define DEFRAG_SETTLE_MS	400
> > +
> > +/*
> > + * Length of the idle/active divergence window (F_IDLE_WORKERS). Fragmentation
> > + * pressure is still on for its whole duration, so the shrinker gets a sustained
> > + * opportunity to evict while only half the workers are submitting.
> > + */
> > +#define DEFRAG_IDLE_PHASE_MS	5000
> > +#define DEFRAG_IDLE_ROUND_MS	20
> > +
> > +/* Feature flags for a subtest. */
> > +#define F_FAULT_INJECT		(1u << 0)	/* force sub-optimal backing */
> > +#define F_THREADS		(1u << 1)	/* many threads */
> > +#define F_SEPARATE_VM		(1u << 2)	/* one VM per thread */
> > +#define F_PROCESSES		(1u << 3)	/* many processes */
> > +#define F_COMPRESS		(1u << 4)	/* route copies through a compressed mid buffer */
> > +#define F_SEPARATE_FD		(1u << 5)	/* one device fd + VM per thread */
> > +#define F_IDLE_WORKERS		(1u << 6)	/* half the workers stop submitting */
> > +#define F_SUSPEND_S3		(1u << 7)	/* S3 cycle while defrag is active */
> > +#define F_SUSPEND_S4		(1u << 8)	/* S4 cycle while defrag is active */
> > +#define F_SUSPEND_S2IDLE	(1u << 9)	/* s2idle cycle while defrag is active */
> > +#define F_SUSPEND		(F_SUSPEND_S2IDLE | F_SUSPEND_S3 | F_SUSPEND_S4)
> > +
> > +/*
> > + * Suspend variants: how long to let the defrag worker run after the pressure
> > + * is lifted before suspending (short, so it is caught mid-flight), and how long
> > + * to wait after resume for it to make progress on whatever it left behind.
> > + * The lead time can be overridden with XE_DEFRAG_SUSPEND_LEAD_MS.
> > + */
> > +#define DEFRAG_SUSPEND_LEAD_MS		10
> > +#define DEFRAG_RESUME_TIMEOUT_MS	5000
> > +#define DEFRAG_RESUME_POLL_MS		50
> > +
> > +/* Compression format used for the intermediate (compressed) buffer. */
> > +#define DEFRAG_COMPRESSION_FORMAT	0
> > +
> > +/*
> > + * Objects per worker, in units of 4K pages (height). Several are deliberately
> > + * NOT a multiple of DEFRAG_PAGES_PER_2M (512), i.e. not aligned to the 2M
> > + * beneficial order, so the tail of the backing cannot be a full 2M chunk.
> > + */
> > +static const uint32_t bo_heights[] = {
> > +	512,	/* 2M   - exactly aligned */
> > +	513,	/* 2M+4K - unaligned */
> > +	511,	/* just under 2M */
> > +	100,	/* 400K - sub-2M */
> > +	1024,	/* 4M   - aligned */
> > +	1025,	/* 4M+4K - unaligned */
> > +	1536,	/* 6M   - aligned */
> > +	2049,	/* 8M+4K - unaligned */
> > +	8192,	/* 32M  - aligned */
> > +	8193,	/* 32M+4K - unaligned */
> > +	16384,	/* 64M  - aligned */
> > +	16385,	/* 64M+4K - unaligned */
> > +};
> > +
> > +struct defrag_bo {
> > +	struct blt_copy_object *src;
> > +	struct blt_copy_object *dst;
> > +	/*
> > +	 * When compression is used, copies are routed SRC -> compressed MID
> > +	 * -> DST instead of a direct SRC -> DST blit. mid is NULL when
> > +	 * compression isn't available/used, in which case gpu_copy() falls
> > +	 * back to the plain single-stage blit.
> > +	 */
> > +	struct blt_copy_object *mid;
> > +	uint32_t bb;
> > +	uint64_t bb_size;
> > +	/* Second batch buffer for the MID -> DST stage; only used with mid. */
> > +	uint32_t bb2;
> > +	uint64_t bb2_size;
> > +	uint64_t size;
> > +	uint32_t seed;
> > +};
> > +
> > +/*
> > + * Cross-worker synchronisation. Lives in MAP_SHARED anonymous memory with a
> > + * PTHREAD_PROCESS_SHARED barrier so the very same code path works for both the
> > + * thread and the process scaling variants.
> > + */
> > +struct defrag_sync {
> > +	pthread_barrier_t barrier;
> > +};
> > +
> > +/*
> > + * Non-GPU fragmentation control, shared by every fragmentation thread in the
> > + * pool. active_bytes tracks how much memory the whole pool currently holds
> > + * mapped, so the controller can tell when the pool has actually reached its
> > + * fragmentation target instead of guessing with a fixed sleep.
> > + */
> > +struct frag_ctl {
> > +	atomic_int stop;
> > +	atomic_int pause;
> > +	atomic_ullong active_bytes;
> > +	uint64_t target_bytes;
> > +	int nthreads;
> > +};
> > +
> > +struct worker_args {
> > +	int fd;
> > +	uint32_t vm;
> > +	uint64_t ahnd;
> > +	int id;
> > +	uint32_t region;
> > +	unsigned int flags;
> > +	struct defrag_sync *sync;
> > +	pthread_t thread;
> > +	/* Residency sampled at the end of the idle/active window. */
> > +	bool idle;
> > +	uint64_t res_total;
> > +	uint64_t res_resident;
> > +};
> > +
> > +/* Also used to size the non-GPU fragmentation thread pool below. */
> > +static int num_workers(void);
> > +
> > +/* -------------------------------------------------------------------------- */
> > +/* Non-GPU fragmentation: anonymous mmap churn + temp-file page cache churn.   */
> > +/* -------------------------------------------------------------------------- */
> > +
> > +#define FRAG_RING_MIN		4
> > +#define FRAG_MAP_MIN		(32ull << 20)
> > +#define FRAG_MAP_MAX		(96ull << 20)
> > +
> > +/*
> > + * How much of currently available system memory the fragmentation pool
> > + * should attempt to hold mapped (and how much headroom to leave so we don't
> > + * provoke the OOM killer), and how much of its own target it must reach
> > + * before the controller considers pre-fragmentation "done".
> > + */
> > +#define FRAG_TARGET_FRACTION	0.75
> > +#define FRAG_MIN_TARGET_BYTES	(256ull << 20)
> > +#define FRAG_PREFILL_FRACTION	0.85
> > +#define FRAG_PREFILL_TIMEOUT_MS	10000
> > +#define FRAG_PREFILL_POLL_MS	50
> > +
> > +/* Per fragmentation-thread arguments; each thread frees this on exit. */
> > +struct frag_thread_args {
> > +	struct frag_ctl *ctl;
> > +	uint64_t budget;
> > +};
> > +
> > +static void frag_punch_holes(char *p, size_t size)
> > +{
> > +	size_t pages = size / DEFRAG_PAGE_SIZE;
> > +	int holes = pages / 4;
> > +	int i;
> > +
> > +	/*
> > +	 * Scatter MADV_DONTNEED over random single pages inside a large mapping.
> > +	 * Returning individual pages to the allocator while keeping the mapping
> > +	 * around is what actually fragments the buddy free lists and starves the
> > +	 * 2M order that the beneficial-order allocation wants.
> > +	 */
> > +	for (i = 0; i < holes; i++) {
> > +		size_t pg = ((size_t)rand() % pages) * DEFRAG_PAGE_SIZE;
> > +
> > +		madvise(p + pg, DEFRAG_PAGE_SIZE, MADV_DONTNEED);
> > +	}
> > +}
> > +
> > +static void frag_file_churn(void)
> > +{
> > +	char path[] = "/tmp/xe_defrag_frag.XXXXXX";
> > +	char buf[SZ_64K];
> > +	int fd, i;
> > +
> > +	fd = mkstemp(path);
> > +	if (fd < 0)
> > +		return;
> > +	unlink(path);
> > +
> > +	memset(buf, rand(), sizeof(buf));
> > +	for (i = 0; i < 64; i++) {
> > +		if (write(fd, buf, sizeof(buf)) != sizeof(buf))
> > +			break;
> > +	}
> > +	fdatasync(fd);
> > +	/* Drop the page-cache pages we just dirtied to keep churning. */
> > +	posix_fadvise(fd, 0, 0, POSIX_FADV_DONTNEED);
> > +	close(fd);
> > +}
> > +
> > +/*
> > + * Each fragmentation thread keeps a ring of live mappings sized off its
> > + * share of the pool's overall byte budget (instead of a fixed small ring),
> > + * so the pool as a whole can be scaled up to actually hold a large fraction
> > + * of system memory rather than just a few hundred MB.
> > + */
> > +static void *frag_thread_fn(void *arg)
> > +{
> > +	struct frag_thread_args *ta = arg;
> > +	struct frag_ctl *ctl = ta->ctl;
> > +	size_t avg_map = (FRAG_MAP_MIN + FRAG_MAP_MAX) / 2;
> > +	int ring_n = ta->budget / avg_map;
> > +	char **ring;
> > +	size_t *ring_sz;
> > +	int slot = 0;
> > +
> > +	if (ring_n < FRAG_RING_MIN)
> > +		ring_n = FRAG_RING_MIN;
> > +
> > +	ring = calloc(ring_n, sizeof(*ring));
> > +	ring_sz = calloc(ring_n, sizeof(*ring_sz));
> > +	igt_assert(ring && ring_sz);
> > +
> > +	while (!atomic_load(&ctl->stop)) {
> > +		size_t size, off;
> > +		char *p;
> > +
> > +		if (atomic_load(&ctl->pause)) {
> > +			usleep(2000);
> > +			continue;
> > +		}
> > +
> > +		size = FRAG_MAP_MIN +
> > +		       ((size_t)rand() % (FRAG_MAP_MAX - FRAG_MAP_MIN));
> > +		size = ALIGN(size, DEFRAG_PAGE_SIZE);
> > +
> > +		p = mmap(NULL, size, PROT_READ | PROT_WRITE,
> > +			 MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
> > +		if (p == MAP_FAILED) {
> > +			usleep(2000);
> > +			continue;
> > +		}
> > +
> > +		/* Fault every page in to actually consume physical memory. */
> > +		for (off = 0; off < size; off += DEFRAG_PAGE_SIZE)
> > +			p[off] = (char)off;
> > +
> > +		frag_punch_holes(p, size);
> > +		frag_file_churn();
> > +
> > +		/* Retire the oldest mapping in the ring, keep this one alive. */
> > +		if (ring[slot]) {
> > +			munmap(ring[slot], ring_sz[slot]);
> > +			atomic_fetch_sub(&ctl->active_bytes, ring_sz[slot]);
> > +		}
> > +		ring[slot] = p;
> > +		ring_sz[slot] = size;
> > +		atomic_fetch_add(&ctl->active_bytes, size);
> > +		slot = (slot + 1) % ring_n;
> > +	}
> > +
> > +	for (slot = 0; slot < ring_n; slot++)
> > +		if (ring[slot])
> > +			munmap(ring[slot], ring_sz[slot]);
> > +
> > +	free(ring);
> > +	free(ring_sz);
> > +	free(ta);
> > +
> > +	return NULL;
> > +}
> > +
> > +/*
> > + * Read a "Key:   <value> kB" line out of /proc/meminfo. Returns the value in
> > + * kB, or -1 if the key wasn't found / the file couldn't be read.
> > + */
> > +static long long meminfo_kb(const char *key)
> > +{
> > +	long long val = -1;
> > +	size_t keylen = strlen(key);
> > +	char line[256];
> > +	FILE *f;
> > +
> > +	f = fopen("/proc/meminfo", "r");
> > +	if (!f)
> > +		return -1;
> > +
> > +	while (fgets(line, sizeof(line), f)) {
> > +		if (!strncmp(line, key, keylen)) {
> > +			sscanf(line + keylen, "%lld", &val);
> > +			break;
> > +		}
> > +	}
> > +	fclose(f);
> > +
> > +	return val;
> > +}
> > +
> > +/*
> > + * Size the fragmentation pool's overall byte budget off currently available
> > + * system memory (not just total RAM), so we aggressively drain high-order
> > + * free lists without reliably provoking the OOM killer.
> > + */
> > +static uint64_t frag_target_bytes(void)
> > +{
> > +	long long total_kb = meminfo_kb("MemTotal:");
> > +	long long avail_kb = meminfo_kb("MemAvailable:");
> > +	uint64_t target;
> > +
> > +	if (avail_kb <= 0)
> > +		avail_kb = total_kb > 0 ? total_kb / 2 : 0;
> > +
> > +	target = (uint64_t)(avail_kb * 1024ull * FRAG_TARGET_FRACTION);
> > +	if (target < FRAG_MIN_TARGET_BYTES)
> > +		target = FRAG_MIN_TARGET_BYTES;
> > +
> > +	igt_info("system memory: total=%lldkB avail=%lldkB frag target=%lluB\n",
> > +		 total_kb, avail_kb, (unsigned long long)target);
> > +
> > +	return target;
> > +}
> > +
> > +/*
> > + * Block (with a generous timeout) until the fragmentation pool has actually
> > + * mapped most of its target, so GPU worker threads/processes only start
> > + * once the system is already mostly fragmented rather than racing it.
> > + */
> > +static void frag_wait_prefill(struct frag_ctl *ctl)
> > +{
> > +	uint64_t want = (uint64_t)(ctl->target_bytes * FRAG_PREFILL_FRACTION);
> > +	int waited_ms = 0;
> > +
> > +	while (waited_ms < FRAG_PREFILL_TIMEOUT_MS) {
> > +		uint64_t have = atomic_load(&ctl->active_bytes);
> > +
> > +		if (have >= want)
> > +			break;
> > +		usleep(FRAG_PREFILL_POLL_MS * 1000);
> > +		waited_ms += FRAG_PREFILL_POLL_MS;
> > +	}
> > +
> > +	igt_info("pre-fragment: active=%lluB target=%lluB (wanted %lluB) after %dms\n",
> > +		 (unsigned long long)atomic_load(&ctl->active_bytes),
> > +		 (unsigned long long)ctl->target_bytes,
> > +		 (unsigned long long)want, waited_ms);
> > +}
> > +
> > +/* -------------------------------------------------------------------------- */
> > +/* TTM beneficial-order fault injection knobs.                                 */
> > +/* -------------------------------------------------------------------------- */
> > +
> > +static int open_fault_dir(void)
> > +{
> > +	char path[PATH_MAX];
> > +	const char *root;
> > +	int dir;
> > +
> > +	root = igt_debugfs_mount();
> > +	igt_assert(root);
> > +
> > +	snprintf(path, sizeof(path), "%s/ttm/beneficial_order_fault_inject",
> > +		 root);
> > +	dir = open(path, O_RDONLY);
> > +
> > +	return dir;
> > +}
> > +
> > +static void set_fault_inject(int dir, bool enable)
> > +{
> > +	igt_assert(dir >= 0);
> > +
> > +	if (enable) {
> > +		igt_sysfs_set_u32(dir, "probability", 100);
> > +		igt_sysfs_printf(dir, "times", "%d", -1);
> > +		igt_sysfs_set_u32(dir, "interval", 4);
> > +		igt_sysfs_set_u32(dir, "space", 0);
> > +		igt_sysfs_set_u32(dir, "verbose", 0);
> > +	} else {
> > +		igt_sysfs_set_u32(dir, "probability", 0);
> > +		igt_sysfs_set_u32(dir, "times", 0);
> > +	}
> > +}
> > +
> > +/* -------------------------------------------------------------------------- */
> > +/* Per-worker GPU workload.                                                    */
> > +/* -------------------------------------------------------------------------- */
> > +
> > +static void fill_pattern(struct blt_copy_object *obj, uint32_t seed)
> > +{
> > +	uint32_t *p = obj->ptr;
> > +	uint64_t n = obj->size / sizeof(*p);
> > +	uint64_t i;
> > +
> > +	for (i = 0; i < n; i++)
> > +		p[i] = seed + (uint32_t)i;
> > +}
> > +
> > +static void verify_pattern(struct blt_copy_object *obj, uint32_t seed,
> > +			   int id, const char *what, uint64_t ahnd)
> > +{
> > +	uint32_t *p = obj->ptr;
> > +	uint64_t n = obj->size / sizeof(*p);
> > +	uint64_t i;
> > +
> > +	for (i = 0; i < n; i++) {
> > +		uint32_t expected = seed + (uint32_t)i;
> > +
> > +		if (p[i] != expected) {
> > +			int64_t delta = (int64_t)p[i] - (int64_t)expected;
> > +			int64_t dw_per_page = DEFRAG_PAGE_SIZE / sizeof(*p);
> > +			uint64_t base_va = get_offset(ahnd, obj->handle,
> > +						      obj->size, 0);
> > +			uint64_t byte_off = i * sizeof(*p);
> > +			uint64_t page = byte_off / DEFRAG_PAGE_SIZE;
> > +			uint32_t src_dw = p[i] - seed; /* implied source dword */
> > +			uint64_t src_page = (uint64_t)src_dw / dw_per_page;
> > +
> > +			igt_critical("worker %d %s corruption at dword %llu: "
> > +				     "expected 0x%08x got 0x%08x (size %llu) "
> > +				     "delta=%lld dwords (%.3f pages)\n",
> > +				     id, what, (unsigned long long)i, expected,
> > +				     p[i], (unsigned long long)obj->size,
> > +				     (long long)delta,
> > +				     (double)delta / (double)dw_per_page);
> > +			igt_critical("worker %d %s VA: bo_base=0x%llx "
> > +				     "dst_page=%llu dst_page_va=0x%llx "
> > +				     "src_page=%llu (bo handle=%u)\n",
> > +				     id, what,
> > +				     (unsigned long long)base_va,
> > +				     (unsigned long long)page,
> > +				     (unsigned long long)(base_va +
> > +					     (page << 12)),
> > +				     (unsigned long long)src_page,
> > +				     obj->handle);
> > +			igt_assert_eq_u32(p[i], expected);
> > +		}
> > +	}
> > +}
> > +
> > +/*
> > + * Whether this device can back a genuinely GPU-compressed intermediate
> > + * buffer in *system memory*. This mirrors the region choice used by
> > + * tests/intel/xe_ccs.c: on gen>=20 platforms without discrete vram, flat-CCS
> > + * compression works against the system memory region directly; older/vram
> > + * platforms need a dedicated vram region for the compressed surface, which
> > + * this (system-memory only) test doesn't have available.
> > + */
> > +static bool defrag_compression_supported(int fd)
> > +{
> > +	return blt_block_copy_supports_compression(fd) &&
> > +	       blt_platform_has_flat_ccs_enabled(fd) &&
> > +	       intel_gen(intel_get_drm_devid(fd)) >= 20 &&
> > +	       !xe_has_vram(fd);
> > +}
> > +
> > +/*
> > + * Plain SRC -> DST blit, or - when bo->mid is set - a two-stage
> > + * SRC -> compressed MID -> DST sequence. The two stages use separate batch
> > + * buffers (bo->bb / bo->bb2) since they are submitted back-to-back without an
> > + * intervening CPU wait: reusing a single batch buffer for both would risk the
> > + * second stage's commands overwriting the first stage's while the GPU is
> > + * still reading it. Ordering between the two stages is guaranteed by both
> > + * being submitted, in order, to the same exec queue/context.
> > + */
> > +static void gpu_copy(int fd, const intel_ctx_t *ctx, uint64_t ahnd,
> > +		     uint32_t bb, uint64_t bb_size, uint32_t region,
> > +		     struct defrag_bo *bo)
> > +{
> > +	struct blt_copy_data blt = {};
> > +	struct blt_block_copy_data_ext ext = {};
> > +	struct blt_block_copy_data_ext *pext = &ext;
> > +
> > +	/*
> > +	 * Platforms that use the extended XY_BLOCK_COPY command must be given a
> > +	 * (non-NULL) extended data struct; otherwise the shorter command is
> > +	 * emitted and the engine misparses the trailing dwords as addresses.
> > +	 */
> > +	if (!blt_uses_extended_block_copy(fd))
> > +		pext = NULL;
> > +
> > +	if (bo->mid) {
> > +		/* Stage 1: SRC -> compressed MID. */
> > +		blt_copy_init(fd, &blt);
> > +		blt.color_depth = CD_32bit;
> > +		blt_set_copy_object(&blt.src, bo->src);
> > +		blt_set_copy_object(&blt.dst, bo->mid);
> > +		blt_set_object_ext(&ext.src, 0, bo->src->x2, bo->src->y2,
> > +				   SURFACE_TYPE_2D);
> > +		blt_set_object_ext(&ext.dst, DEFRAG_COMPRESSION_FORMAT,
> > +				   bo->mid->x2, bo->mid->y2, SURFACE_TYPE_2D);
> > +		blt_set_batch(&blt.bb, bb, bb_size, region);
> > +		blt_block_copy(fd, ctx, NULL, ahnd, &blt, pext);
> > +
> > +		/* Stage 2: compressed MID -> DST. */
> > +		blt_copy_init(fd, &blt);
> > +		blt.color_depth = CD_32bit;
> > +		blt_set_copy_object(&blt.src, bo->mid);
> > +		blt_set_copy_object(&blt.dst, bo->dst);
> > +		blt_set_object_ext(&ext.src, DEFRAG_COMPRESSION_FORMAT,
> > +				   bo->mid->x2, bo->mid->y2, SURFACE_TYPE_2D);
> > +		blt_set_object_ext(&ext.dst, 0, bo->dst->x2, bo->dst->y2,
> > +				   SURFACE_TYPE_2D);
> > +		blt_set_batch(&blt.bb, bo->bb2, bo->bb2_size, region);
> > +		blt_block_copy(fd, ctx, NULL, ahnd, &blt, pext);
> > +		return;
> > +	}
> > +
> > +	blt_copy_init(fd, &blt);
> > +	blt.color_depth = CD_32bit;
> > +	blt_set_copy_object(&blt.src, bo->src);
> > +	blt_set_copy_object(&blt.dst, bo->dst);
> > +	blt_set_batch(&blt.bb, bb, bb_size, region);
> > +	blt_block_copy(fd, ctx, NULL, ahnd, &blt, pext);
> > +}
> > +
> > +/*
> > + * One round: (re)pattern each src from the CPU, GPU-copy src->dst, then verify
> > + * the copy landed. Used during warm-up while the objects are freshly patterned.
> > + */
> > +static void workload_round(int fd, intel_ctx_t *ctx, uint64_t ahnd,
> > +			   uint32_t region, struct defrag_bo *bos,
> > +			   int n_bos, int id)
> > +{
> > +	int i;
> > +
> > +	for (i = 0; i < n_bos; i++) {
> > +		fill_pattern(bos[i].src, bos[i].seed);
> > +		/*
> > +		 * Confirm the copy INPUT is intact right before submitting: if
> > +		 * src is already wrong here, the corruption came from the
> > +		 * backing/move, not from the blit itself.
> > +		 */
> > +		verify_pattern(bos[i].src, bos[i].seed, id, "src-pre-copy", ahnd);
> > +		gpu_copy(fd, ctx, ahnd, bos[i].bb, bos[i].bb_size, region,
> > +			 &bos[i]);
> > +	}
> > +
> > +	igt_assert(!intel_ctx_xe_sync(ctx, false));
> > +
> > +	for (i = 0; i < n_bos; i++) {
> > +		/* Re-check src post-copy to catch a move that happened during. */
> > +		verify_pattern(bos[i].src, bos[i].seed, id, "src-post-copy", ahnd);
> > +		verify_pattern(bos[i].dst, bos[i].seed, id, "copy", ahnd);
> > +	}
> > +}
> > +
> > +static void worker_idle_phase(struct worker_args *w, intel_ctx_t *ctx,
> > +			      uint64_t ahnd, struct defrag_bo *bos, int n_bos);
> > +
> > +static void worker_run(struct worker_args *w)
> > +{
> > +	struct drm_xe_engine_class_instance inst = {
> > +		.engine_class = DRM_XE_ENGINE_CLASS_COPY,
> > +	};
> > +	int n_bos = ARRAY_SIZE(bo_heights);
> > +	uint64_t bb_size = xe_bb_size(w->fd, SZ_2M);
> > +	struct blt_copy_data init = {};
> > +	struct defrag_bo *bos;
> > +	intel_ctx_t *ctx;
> > +	uint32_t exec_queue;
> > +	uint64_t ahnd;
> > +	uint32_t sync_out = syncobj_create(w->fd, 0);
> > +	bool own_ahnd = !w->ahnd;
> > +	int i, r;
> > +
> > +	bos = calloc(n_bos, sizeof(*bos));
> > +	igt_assert(bos);
> > +
> > +	exec_queue = xe_exec_queue_create(w->fd, w->vm, &inst, 0);
> > +	ctx = intel_ctx_xe(w->fd, w->vm, exec_queue, 0, 0, sync_out);
> > +	/*
> > +	 * When several workers share a VM they must also share the (VM-keyed)
> > +	 * allocator handle. intel_allocator_close() untracks the handle on every
> > +	 * put_ahnd() regardless of refcount, so letting each worker open+close
> > +	 * it independently tears the shared bind tracking down on the first
> > +	 * worker to exit - while the others' objects are still bound and their
> > +	 * GPU work may still be in flight on that VM. The parent therefore owns
> > +	 * the shared handle and we borrow it here; only a privately-opened
> > +	 * handle is closed by the worker.
> > +	 */
> > +	ahnd = own_ahnd ?
> > +	       intel_allocator_open_full(w->fd, w->vm, 0, 0,
> > +					 INTEL_ALLOCATOR_SIMPLE,
> > +					 ALLOC_STRATEGY_LOW_TO_HIGH, 0) :
> > +	       w->ahnd;
> > +
> > +	blt_copy_init(w->fd, &init);
> > +	for (i = 0; i < n_bos; i++) {
> > +		bos[i].src = blt_create_object(&init, w->region,
> > +					       DEFRAG_WIDTH_DW, bo_heights[i],
> > +					       DEFRAG_BPP, 0, T_LINEAR,
> > +					       COMPRESSION_DISABLED, 0, true);
> > +		bos[i].dst = blt_create_object(&init, w->region,
> > +					       DEFRAG_WIDTH_DW, bo_heights[i],
> > +					       DEFRAG_BPP, 0, T_LINEAR,
> > +					       COMPRESSION_DISABLED, 0, true);
> > +		bos[i].size = bos[i].src->size;
> > +		bos[i].seed = (w->id << 24) ^ (bo_heights[i] << 8) ^ (i + 1);
> > +		bos[i].bb = xe_bo_create(w->fd, 0, bb_size, w->region, 0);
> > +		bos[i].bb_size = bb_size;
> > +		igt_assert_eq_u64(bos[i].src->size, bos[i].dst->size);
> > +
> > +		if (w->flags & F_COMPRESS) {
> > +			/*
> > +			 * Compressed mid buffer: no CPU mapping needed since
> > +			 * its contents are never inspected directly, only
> > +			 * round-tripped through the GPU. Uses the uncached
> > +			 * MOCS index like other compressed-surface users
> > +			 * (e.g. tests/intel/xe_ccs.c) since blt_create_object()
> > +			 * already derives the right PAT index for it.
> > +			 */
> > +			bos[i].mid = blt_create_object(&init, w->region,
> > +						       DEFRAG_WIDTH_DW,
> > +						       bo_heights[i], DEFRAG_BPP,
> > +						       intel_get_uc_mocs_index(w->fd),
> > +						       T_LINEAR,
> > +						       COMPRESSION_ENABLED,
> > +						       COMPRESSION_TYPE_3D,
> > +						       false);
> > +			igt_assert_eq_u64(bos[i].mid->size, bos[i].src->size);
> > +			bos[i].bb2 = xe_bo_create(w->fd, 0, bb_size, w->region, 0);
> > +			bos[i].bb2_size = bb_size;
> > +		}
> > +
> > +		/*
> > +		 * Force + report the GPU addresses the batches will reference,
> > +		 * so a pagefault can be correlated to a specific object (and to
> > +		 * prove whether the faulting VA was ever handed out/bound).
> > +		 */
> > +		if (igt_debug_on(getenv("XE_DEFRAG_DEBUG") != NULL)) {
> > +			uint64_t so = get_offset(ahnd, bos[i].src->handle,
> > +						 bos[i].size, 0);
> > +			uint64_t doff = get_offset(ahnd, bos[i].dst->handle,
> > +						   bos[i].size, 0);
> > +
> > +			igt_info("worker %d bo[%d] h=%u pages size=%#llx "
> > +				 "src_va=%#llx dst_va=%#llx%s\n",
> > +				 w->id, i, bo_heights[i],
> > +				 (unsigned long long)bos[i].size,
> > +				 (unsigned long long)so,
> > +				 (unsigned long long)doff,
> > +				 bos[i].mid ? " (compressed mid)" : "");
> > +		}
> > +	}
> > +
> > +	/*
> > +	 * Phase A: pattern + GPU copy + verify while beneficial-order allocation
> > +	 * is being forced to fail. Every object here ends up backed at a
> > +	 * sub-optimal order and gets queued on the driver's defrag list.
> > +	 */
> > +	for (r = 0; r < DEFRAG_WARMUP_ROUNDS; r++) {
> > +		workload_round(w->fd, ctx, ahnd, w->region, bos, n_bos, w->id);
> > +		usleep(DEFRAG_WARMUP_ROUND_MS * 1000);
> > +	}
> > +
> > +	/*
> > +	 * Optional idle/active divergence window, still under fragmentation
> > +	 * pressure. See worker_idle_phase().
> > +	 */
> > +	if (w->flags & F_IDLE_WORKERS)
> > +		worker_idle_phase(w, ctx, ahnd, bos, n_bos);
> > +
> > +	/* Rendezvous #1: everyone has sub-optimal backing on the defrag list. */
> > +	pthread_barrier_wait(&w->sync->barrier);
> > +
> > +	/*
> > +	 * Controller now disables fault injection, pauses fragmentation and lets
> > +	 * the defrag worker run. Rendezvous #2 releases us once it has settled.
> > +	 */
> > +	pthread_barrier_wait(&w->sync->barrier);
> > +
> > +	/*
> > +	 * Phase B: the objects may have been moved and re-copied to fresh
> > +	 * beneficial-order backing underneath us. Their contents must have
> > +	 * survived the defrag move. Verify the CPU-visible data is intact and
> > +	 * re-issue a GPU copy to prove the (possibly relocated) BO is still
> > +	 * bound and GPU-accessible.
> > +	 */
> > +	for (i = 0; i < n_bos; i++) {
> > +		verify_pattern(bos[i].src, bos[i].seed, w->id, "post-defrag src", ahnd);
> > +		verify_pattern(bos[i].dst, bos[i].seed, w->id, "post-defrag dst", ahnd);
> > +	}
> > +	for (i = 0; i < n_bos; i++) {
> > +		/* Wipe dst, re-copy from src on the GPU, re-verify. */
> > +		memset(bos[i].dst->ptr, 0, bos[i].size);
> > +		gpu_copy(w->fd, ctx, ahnd, bos[i].bb, bos[i].bb_size,
> > +			 w->region, &bos[i]);
> > +	}
> > +	igt_assert(!intel_ctx_xe_sync(ctx, false));
> > +	for (i = 0; i < n_bos; i++)
> > +		verify_pattern(bos[i].dst, bos[i].seed, w->id, "post-defrag copy", ahnd);
> > +
> > +	/* Rendezvous #3: safe to tear down. */
> > +	pthread_barrier_wait(&w->sync->barrier);
> > +
> > +	/*
> > +	 * Drop the GPU context/queue first so this worker's copies are
> > +	 * guaranteed idle, then release the objects (freeing their VA in the -
> > +	 * possibly shared - allocator). Only close the allocator handle if we
> > +	 * opened it privately; a shared handle is owned by the parent.
> > +	 */
> > +	intel_ctx_destroy(w->fd, ctx);
> > +	xe_exec_queue_destroy(w->fd, exec_queue);
> > +
> > +	for (i = 0; i < n_bos; i++) {
> > +		blt_destroy_object_and_alloc_free(w->fd, ahnd, bos[i].src);
> > +		blt_destroy_object_and_alloc_free(w->fd, ahnd, bos[i].dst);
> > +		if (bos[i].mid)
> > +			blt_destroy_object_and_alloc_free(w->fd, ahnd, bos[i].mid);
> > +		gem_close(w->fd, bos[i].bb);
> > +		if (bos[i].bb2)
> > +			gem_close(w->fd, bos[i].bb2);
> > +	}
> > +	syncobj_destroy(w->fd, sync_out);
> > +	if (own_ahnd)
> > +		put_ahnd(ahnd);
> > +	free(bos);
> > +}
> > +
> > +/*
> > + * Sample this worker's own DRM client residency from fdinfo.
> > + *
> > + * With F_SEPARATE_FD every worker has a private fd, hence a private xe_file and
> > + * its own fdinfo accounting - the same per-client view used to diagnose Chrome's
> > + * GPU process. Without it every worker reads the one shared client and all the
> > + * samples are necessarily identical.
> > + */
> > +static void worker_sample_residency(struct worker_args *w)
> > +{
> > +	struct drm_client_fdinfo info = {};
> > +	unsigned int i;
> > +
> > +	w->res_total = 0;
> > +	w->res_resident = 0;
> > +
> > +	if (!igt_parse_drm_fdinfo(w->fd, &info, NULL, 0, NULL, 0)) {
> > +		igt_debug("worker %d: no parsable fdinfo\n", w->id);
> > +		return;
> > +	}
> > +
> > +	for (i = 0; i <= info.last_region_index; i++) {
> > +		w->res_total += info.region_mem[i].total;
> > +		w->res_resident += info.region_mem[i].resident;
> > +	}
> > +}
> > +
> > +/*
> > + * Idle/active divergence window.
> > + *
> > + * Half the workers (odd ids) stop submitting entirely while the rest keep
> > + * exec'ing under sustained fragmentation pressure. This is the whole point of
> > + * the separate-fd variant: if each worker owns its own VM, an idle worker's
> > + * objects can be evicted and *stay* evicted, because nothing revalidates them.
> > + * When the VM is shared, every active worker's exec revalidates the entire
> > + * VM's bound set - including the idle workers' objects - so nothing ever goes
> > + * cold. Residency is sampled at the end of the window, before the controller
> > + * pauses fragmentation at rendezvous #1.
> > + */
> > +static void worker_idle_phase(struct worker_args *w, intel_ctx_t *ctx,
> > +			      uint64_t ahnd, struct defrag_bo *bos, int n_bos)
> > +{
> > +	struct timespec start = {};
> > +	int window_ms = DEFRAG_IDLE_PHASE_MS;
> > +	const char *env = getenv("XE_DEFRAG_IDLE_MS");
> > +	int elapsed;
> > +
> > +	if (env)
> > +		window_ms = atoi(env);
> > +
> > +	w->idle = w->id & 1;
> > +
> > +	igt_gettime(&start);
> > +	while ((elapsed = igt_nsec_elapsed(&start) / NSEC_PER_MSEC) <
> > +	       window_ms) {
> > +		if (w->idle) {
> > +			/*
> > +			 * Deliberately no exec and no CPU touch of the BOs:
> > +			 * either would pull the backing straight back in and
> > +			 * defeat the measurement.
> > +			 */
> > +			usleep(DEFRAG_IDLE_ROUND_MS * 1000);
> > +			continue;
> > +		}
> > +
> > +		workload_round(w->fd, ctx, ahnd, w->region, bos, n_bos, w->id);
> > +		usleep(DEFRAG_IDLE_ROUND_MS * 1000);
> > +	}
> > +
> > +	worker_sample_residency(w);
> > +}
> > +
> > +static void *worker_thread(void *arg)
> > +{
> > +	worker_run(arg);
> > +	return NULL;
> > +}
> > +
> > +/* -------------------------------------------------------------------------- */
> > +/* Orchestration.                                                              */
> > +/* -------------------------------------------------------------------------- */
> > +
> > +static struct defrag_sync *sync_create(int nparties)
> > +{
> > +	pthread_barrierattr_t attr;
> > +	struct defrag_sync *s;
> > +
> > +	s = mmap(NULL, sizeof(*s), PROT_READ | PROT_WRITE,
> > +		 MAP_SHARED | MAP_ANONYMOUS, -1, 0);
> > +	igt_assert(s != MAP_FAILED);
> > +
> > +	pthread_barrierattr_init(&attr);
> > +	pthread_barrierattr_setpshared(&attr, PTHREAD_PROCESS_SHARED);
> > +	pthread_barrier_init(&s->barrier, &attr, nparties);
> > +	pthread_barrierattr_destroy(&attr);
> > +
> > +	return s;
> > +}
> > +
> > +static void sync_destroy(struct defrag_sync *s)
> > +{
> > +	pthread_barrier_destroy(&s->barrier);
> > +	munmap(s, sizeof(*s));
> > +}
> > +
> > +static int defrag_stat(int fd, const char *name)
> > +{
> > +	/* Primary GT owns the defrag counters. */
> > +	return xe_gt_stats_get_count(fd, 0, name);
> > +}
> > +
> > +static bool sysfs_power_has(const char *attr, const char *what)
> > +{
> > +	char path[64], buf[256] = {};
> > +	bool found = false;
> > +	FILE *f;
> > +
> > +	snprintf(path, sizeof(path), "/sys/power/%s", attr);
> > +	f = fopen(path, "r");
> > +	if (!f)
> > +		return false;
> > +	if (fgets(buf, sizeof(buf), f))
> > +		found = strstr(buf, what);
> > +	fclose(f);
> > +
> > +	return found;
> > +}
> > +
> > +/*
> > + * igt_system_suspend_autoresume() skips when the requested state isn't usable.
> > + * The controller calls it while workers are parked on a barrier, so a skip
> > + * there would strand them. Check the same preconditions before any thread
> > + * starts instead.
> > + */
> > +static void defrag_require_suspend(unsigned int flags)
> > +{
> > +	if (flags & F_SUSPEND_S2IDLE)
> > +		igt_require_f(sysfs_power_has("state", "freeze"),
> > +			      "suspend-to-idle not supported\n");
> > +
> > +	if (flags & F_SUSPEND_S3) {
> > +		igt_require_f(sysfs_power_has("state", "mem"),
> > +			      "suspend-to-RAM not supported\n");
> > +		igt_require_f(sysfs_power_has("mem_sleep", "deep"),
> > +			      "S3 (deep) not supported\n");
> > +	}
> > +
> > +	if (flags & F_SUSPEND_S4) {
> > +		igt_require_f(sysfs_power_has("state", "disk"),
> > +			      "hibernation not supported\n");
> > +		igt_require_f(igt_get_total_swap_mb() > 0,
> > +			      "hibernation requires swap space\n");
> > +		igt_require_f(access("/sys/power/pm_test", R_OK | W_OK) == 0,
> > +			      "/sys/power/pm_test not available (needs CONFIG_PM_DEBUG)\n");
> > +	}
> > +}
> > +
> > +/*
> > + * Lid close + open while the defrag worker is mid-flight.
> > + *
> > + * Called with fault injection already lifted and the fragmentation pool paused,
> > + * i.e. the moment the worker starts re-backing the queued objects at 2M. After a
> > + * short lead, suspend (s2idle, S3, or S4 through the device freeze/thaw path
> > + * like xe_pm) and resume. Any work still outstanding at suspend time must then
> > + * make progress after resume; the workers separately verify every object's
> > + * contents and GPU usability once released into phase B.
> > + */
> > +static void defrag_suspend_cycle(int fd, unsigned int flags, int queued,
> > +				 int success_before)
> > +{
> > +	enum igt_suspend_state state = SUSPEND_STATE_S3;
> > +	enum igt_suspend_test test = SUSPEND_TEST_NONE;
> > +	const char *name = "S3";
> > +	const char *env = getenv("XE_DEFRAG_SUSPEND_LEAD_MS");
> > +	int lead_ms = env ? atoi(env) : DEFRAG_SUSPEND_LEAD_MS;
> > +	int pre, resumed, post, waited_ms = 0;
> > +
> > +	if (flags & F_SUSPEND_S2IDLE) {
> > +		state = SUSPEND_STATE_FREEZE;
> > +		name = "s2idle";
> > +	} else if (flags & F_SUSPEND_S4) {
> > +		state = SUSPEND_STATE_DISK;
> > +		test = SUSPEND_TEST_DEVICES;
> > +		name = "S4";
> > +	}
> > +
> > +	usleep(lead_ms * 1000);
> > +
> > +	pre = defrag_stat(fd, "defrag_success_count");
> > +	igt_info("suspending (%s) %dms into defrag: success %d -> %d of %d queued\n",
> > +		 name, lead_ms,
> > +		 success_before, pre, queued);
> > +
> > +	igt_system_suspend_autoresume(state, test);
> > +
> > +	resumed = defrag_stat(fd, "defrag_success_count");
> > +	usleep(DEFRAG_SETTLE_MS * 1000);
> > +	post = defrag_stat(fd, "defrag_success_count");
> > +
> > +	/* Only demand progress if work was actually left over at suspend. */
> > +	if (queued > 0 && pre >= 0 && success_before >= 0 &&
> > +	    pre - success_before < queued) {
> > +		while (post <= pre && waited_ms < DEFRAG_RESUME_TIMEOUT_MS) {
> > +			usleep(DEFRAG_RESUME_POLL_MS * 1000);
> > +			waited_ms += DEFRAG_RESUME_POLL_MS;
> > +			post = defrag_stat(fd, "defrag_success_count");
> > +		}
> > +
> > +		igt_info("resumed: success %d at resume -> %d after %dms\n",
> > +			 resumed, post, DEFRAG_SETTLE_MS + waited_ms);
> > +		igt_assert_f(post > pre,
> > +			     "defrag made no progress after resume (%d outstanding at suspend)\n",
> > +			     queued - (pre - success_before));
> > +	} else {
> > +		igt_info("resumed: success %d at resume -> %d (nothing outstanding at suspend)\n",
> > +			 resumed, post);
> > +	}
> > +}
> > +
> > +/*
> > + * The controller drives the global (system-wide) knobs around the phased
> > + * worker run: it forces sub-optimal backing for phase A, then lifts the
> > + * pressure and gives the defrag worker time to upgrade the objects for phase B.
> > + */
> > +static void controller_run(int fd, int fault_dir, struct frag_ctl *frag,
> > +			   struct defrag_sync *sync, unsigned int flags)
> > +{
> > +	int added_before = -1, added_after = -1, success_before = -1,
> > +	    success_after = -1;
> > +
> > +	if (flags & F_FAULT_INJECT)
> > +		added_before = defrag_stat(fd, "defrag_added_count");
> > +	success_before = defrag_stat(fd, "defrag_success_count");
> > +
> > +	/* Rendezvous #1: workers finished phase A. */
> > +	pthread_barrier_wait(&sync->barrier);
> > +
> > +	if (flags & F_FAULT_INJECT) {
> > +		added_after = defrag_stat(fd, "defrag_added_count");
> > +		if (added_before >= 0 && added_after >= 0) {
> > +			igt_info("defrag_added_count: %d -> %d\n",
> > +				 added_before, added_after);
> > +			igt_assert_f(added_after > added_before,
> > +				     "expected BOs to be queued for defrag\n");
> > +		}
> > +		/* Let the worker actually re-back objects at 2M. */
> > +		set_fault_inject(fault_dir, false);
> > +	}
> > +
> > +	/* Pause the CPU pressure so 2M chunks become available again. */
> > +	atomic_store(&frag->pause, 1);
> > +
> > +	if (flags & F_SUSPEND) {
> > +		int queued = (added_before >= 0 && added_after >= 0) ?
> > +			     added_after - added_before : 0;
> > +
> > +		defrag_suspend_cycle(fd, flags, queued, success_before);
> > +	} else {
> > +		usleep(DEFRAG_SETTLE_MS * 1000);
> > +	}
> > +
> > +	success_after = defrag_stat(fd, "defrag_success_count");
> > +	if (success_before >= 0 && success_after >= 0)
> > +		igt_info("defrag_success_count: %d -> %d\n",
> > +			 success_before, success_after);
> > +
> > +	/* Rendezvous #2: release workers into phase B. */
> > +	pthread_barrier_wait(&sync->barrier);
> > +
> > +	/* Rendezvous #3: workers are done verifying. */
> > +	pthread_barrier_wait(&sync->barrier);
> > +
> > +	atomic_store(&frag->pause, 0);
> > +}
> > +
> > +static int num_workers(void)
> > +{
> > +	int n = sysconf(_SC_NPROCESSORS_ONLN);
> > +
> > +	return clamp(n, 2, 8);
> > +}
> > +
> > +/*
> > + * Report the idle-vs-active residency split.
> > + *
> > + * The number that matters is the idle workers' resident/total ratio: a ratio
> > + * near 1.0 means their backing was revalidated behind their back (nothing ever
> > + * went cold), which is exactly the Chrome single-VM pathology. A clearly lower
> > + * idle ratio than the active one means per-VM partitioning let the idle working
> > + * set stay evicted.
> > + */
> > +static void report_idle_residency(struct worker_args *args, int n,
> > +				  bool separate_fd)
> > +{
> > +	uint64_t idle_total = 0, idle_res = 0;
> > +	uint64_t act_total = 0, act_res = 0;
> > +	int i;
> > +
> > +	for (i = 0; i < n; i++) {
> > +		igt_info("worker %d (%s): total %"PRIu64" KiB resident %"PRIu64" KiB\n",
> > +			 args[i].id, args[i].idle ? "idle" : "active",
> > +			 args[i].res_total / 1024, args[i].res_resident / 1024);
> > +
> > +		if (args[i].idle) {
> > +			idle_total += args[i].res_total;
> > +			idle_res += args[i].res_resident;
> > +		} else {
> > +			act_total += args[i].res_total;
> > +			act_res += args[i].res_resident;
> > +		}
> > +	}
> > +
> > +	if (!separate_fd) {
> > +		/*
> > +		 * All workers share one DRM client, so idle and active cannot
> > +		 * be told apart - which is precisely the property under test.
> > +		 * The one client's ratio is still the directly comparable
> > +		 * number: it is the whole VM's working set.
> > +		 */
> > +		if (args[0].res_total)
> > +			igt_info("VM-wide resident/total = %.4f (shared fd: "
> > +				 "idle and active are indistinguishable)\n",
> > +				 (double)args[0].res_resident /
> > +				 (double)args[0].res_total);
> > +		return;
> > +	}
> > +
> > +	if (idle_total + act_total)
> > +		igt_info("overall resident/total = %.4f\n",
> > +			 (double)(idle_res + act_res) /
> > +			 (double)(idle_total + act_total));
> > +	if (idle_total)
> > +		igt_info("idle   resident/total = %.4f\n",
> > +			 (double)idle_res / (double)idle_total);
> > +	if (act_total)
> > +		igt_info("active resident/total = %.4f\n",
> > +			 (double)act_res / (double)act_total);
> > +}
> > +
> > +static void run_threads(int fd, uint32_t region, int fault_dir,
> > +			struct frag_ctl *frag, unsigned int flags)
> > +{
> > +	int n = (flags & F_THREADS) ? num_workers() : 1;
> > +	struct defrag_sync *sync = sync_create(n + 1);
> > +	struct worker_args *args = calloc(n, sizeof(*args));
> > +	bool separate_fd = flags & F_SEPARATE_FD;
> > +	bool separate_vm = flags & (F_SEPARATE_VM | F_SEPARATE_FD);
> > +	uint32_t shared_vm = 0;
> > +	uint64_t shared_ahnd = 0;
> > +	int i;
> > +
> > +	igt_assert(args);
> > +
> > +	if (!separate_vm) {
> > +		shared_vm = xe_vm_create(fd, 0, 0);
> > +		/*
> > +		 * Workers sharing a VM must share its (VM-keyed) allocator
> > +		 * handle. Own it here so it strictly outlives every worker's
> > +		 * GPU work; letting workers open+close it themselves would
> > +		 * untrack the shared state on the first worker to exit.
> > +		 */
> > +		shared_ahnd = intel_allocator_open_full_flags(fd, shared_vm, 0, 0,
> > +							INTEL_ALLOCATOR_SIMPLE,
> > +							ALLOC_STRATEGY_LOW_TO_HIGH,
> > +							0,
> > +							INTEL_ALLOCATOR_OPEN_FLAG_SYNC_BIND);
> > +	}
> > +
> > +	/*
> > +	 * Open every private fd up front, from this thread, rather than racing
> > +	 * drm_open_driver() from the workers themselves.
> > +	 */
> > +	for (i = 0; i < n; i++) {
> > +		args[i].fd = separate_fd ? drm_open_driver(DRIVER_XE) : fd;
> > +		args[i].id = i;
> > +		args[i].region = separate_fd ?
> > +				 system_memory(args[i].fd) : region;
> > +		args[i].flags = flags;
> > +		args[i].sync = sync;
> > +		args[i].vm = separate_vm ?
> > +			     xe_vm_create(args[i].fd, 0, 0) : shared_vm;
> > +		args[i].ahnd = shared_ahnd;	/* 0 => worker opens its own */
> > +	}
> > +
> > +	for (i = 0; i < n; i++)
> > +		pthread_create(&args[i].thread, NULL, worker_thread, &args[i]);
> > +
> > +	controller_run(fd, fault_dir, frag, sync, flags);
> > +
> > +	for (i = 0; i < n; i++)
> > +		pthread_join(args[i].thread, NULL);
> > +
> > +	if (flags & F_IDLE_WORKERS)
> > +		report_idle_residency(args, n, separate_fd);
> > +
> > +	if (separate_vm) {
> > +		for (i = 0; i < n; i++) {
> > +			xe_vm_destroy(args[i].fd, args[i].vm);
> > +			if (separate_fd)
> > +				drm_close_driver(args[i].fd);
> > +		}
> > +	} else {
> > +		put_ahnd(shared_ahnd);
> > +		xe_vm_destroy(fd, shared_vm);
> > +	}
> > +
> > +	sync_destroy(sync);
> > +	free(args);
> > +}
> > +
> > +static void run_processes(int fd, uint32_t region, int fault_dir,
> > +			  struct frag_ctl *frag, unsigned int flags)
> > +{
> > +	int n = num_workers();
> > +	struct defrag_sync *sync = sync_create(n + 1);
> > +
> > +	/*
> > +	 * The IGT allocator keeps global state; coordinate it across the fork so
> > +	 * each child's independent address space is tracked correctly.
> > +	 */
> > +	intel_allocator_multiprocess_start();
> > +
> > +	/*
> > +	 * Each child opens its own device fd and VM: a fully independent
> > +	 * address space per process. The parent stays the controller and owns
> > +	 * the global fault-injection / fragmentation knobs.
> > +	 */
> > +	igt_fork(child, n) {
> > +		struct worker_args w = { };
> > +		int cfd = drm_open_driver(DRIVER_XE);
> > +
> > +		w.fd = cfd;
> > +		w.id = child;
> > +		w.region = system_memory(cfd);
> > +		w.flags = flags;
> > +		w.sync = sync;
> > +		w.vm = xe_vm_create(cfd, 0, 0);
> > +
> > +		worker_run(&w);
> > +
> > +		xe_vm_destroy(cfd, w.vm);
> > +		drm_close_driver(cfd);
> > +	}
> > +
> > +	controller_run(fd, fault_dir, frag, sync, flags);
> > +
> > +	igt_waitchildren();
> > +	intel_allocator_multiprocess_stop();
> > +	sync_destroy(sync);
> > +}
> > +
> > +static void test_defrag(int fd, unsigned int flags)
> > +{
> > +	uint32_t region = system_memory(fd);
> > +	struct frag_ctl frag = { };
> > +	int fault_dir = -1;
> > +	int nfrag = num_workers();
> > +	pthread_t frag_tid[8];
> > +	uint64_t target = frag_target_bytes();
> > +	uint64_t per_thread = target / nfrag;
> > +	int i;
> > +
> > +	igt_assert(nfrag <= ARRAY_SIZE(frag_tid));
> > +
> > +	if (flags & F_SUSPEND)
> > +		defrag_require_suspend(flags);
> > +
> > +	/*
> > +	 * Opportunistically route copies through a genuinely GPU-compressed
> > +	 * intermediate buffer when the platform supports it, so the defrag
> > +	 * list also carries objects with real CCS aux data. Silently falls
> > +	 * back to a plain SRC -> DST blit elsewhere.
> > +	 */
> > +	if (defrag_compression_supported(fd))
> > +		flags |= F_COMPRESS;
> > +
> > +	if (flags & F_FAULT_INJECT) {
> > +		fault_dir = open_fault_dir();
> > +		igt_require(fault_dir >= 0);
> > +		set_fault_inject(fault_dir, true);
> > +	}
> > +
> > +	/* Continuous non-GPU memory pressure for the duration of the test. */
> > +	atomic_store(&frag.stop, 0);
> > +	atomic_store(&frag.pause, 0);
> > +	atomic_store(&frag.active_bytes, 0);
> > +	frag.target_bytes = target;
> > +	frag.nthreads = nfrag;
> > +
> > +	for (i = 0; i < nfrag; i++) {
> > +		struct frag_thread_args *ta = malloc(sizeof(*ta));
> > +
> > +		igt_assert(ta);
> > +		ta->ctl = &frag;
> > +		ta->budget = per_thread;
> > +		pthread_create(&frag_tid[i], NULL, frag_thread_fn, ta);
> > +	}
> > +
> > +	/*
> > +	 * Let the pool mostly fragment memory before any GPU worker
> > +	 * thread/process is created, so the high-order free lists are
> > +	 * already drained by the time GPU BOs start getting allocated.
> > +	 */
> > +	frag_wait_prefill(&frag);
> > +
> > +	if (flags & F_PROCESSES)
> > +		run_processes(fd, region, fault_dir, &frag, flags);
> > +	else
> > +		run_threads(fd, region, fault_dir, &frag, flags);
> > +
> > +	atomic_store(&frag.stop, 1);
> > +	for (i = 0; i < nfrag; i++)
> > +		pthread_join(frag_tid[i], NULL);
> > +
> > +	if (fault_dir >= 0) {
> > +		/* Restore the knob no matter what path we took. */
> > +		set_fault_inject(fault_dir, false);
> > +		close(fault_dir);
> > +	}
> > +}
> > +
> > +int igt_main()
> > +{
> > +	int fault_dir = -1;
> > +	int fd;
> > +
> > +	igt_fixture() {
> > +		fd = drm_open_driver(DRIVER_XE);
> > +		igt_require(blt_has_block_copy(fd));
> > +		igt_require_f(system_memory(fd),
> > +			      "system memory region required\n");
> > +		fault_dir = open_fault_dir();
> > +	}
> > +
> > +	/**
> > +	 * SUBTEST: fault-single
> > +	 * Description:
> > +	 *	Single-threaded: force sub-optimal backing via fault injection,
> > +	 *	then verify integrity across the defrag worker's move.
> > +	 */
> > +	igt_subtest("fault-single")
> > +		test_defrag(fd, F_FAULT_INJECT);
> > +
> > +	/**
> > +	 * SUBTEST: fault-threads-shared-vm
> > +	 * Description:
> > +	 *	Many threads sharing a single VM, with fault injection forcing
> > +	 *	sub-optimal backing.
> > +	 */
> > +	igt_subtest("fault-threads-shared-vm")
> > +		test_defrag(fd, F_FAULT_INJECT | F_THREADS);
> > +
> > +	/**
> > +	 * SUBTEST: fault-threads-separate-vm
> > +	 * Description:
> > +	 *	Many threads each with their own VM, with fault injection forcing
> > +	 *	sub-optimal backing.
> > +	 */
> > +	igt_subtest("fault-threads-separate-vm")
> > +		test_defrag(fd, F_FAULT_INJECT | F_THREADS | F_SEPARATE_VM);
> > +
> > +	/**
> > +	 * SUBTEST: fault-threads-separate-fd
> > +	 * Description:
> > +	 *	Many threads in one process, each with its own device fd and VM
> > +	 *	- the tuple a Vulkan VkDevice maps to - with fault injection
> > +	 *	forcing sub-optimal backing.
> > +	 */
> > +	igt_subtest("fault-threads-separate-fd")
> > +		test_defrag(fd, F_FAULT_INJECT | F_THREADS | F_SEPARATE_FD);
> > +
> > +	/**
> > +	 * SUBTEST: fault-processes
> > +	 * Description:
> > +	 *	Many processes, each with an independent device fd and VM, with
> > +	 *	fault injection forcing sub-optimal backing.
> > +	 */
> > +	igt_subtest("fault-processes")
> > +		test_defrag(fd, F_FAULT_INJECT | F_PROCESSES);
> > +
> > +	/**
> > +	 * SUBTEST: fragment-threads-shared-vm
> > +	 * Description:
> > +	 *	Many threads sharing a VM, relying only on the non-GPU
> > +	 *	fragmentation thread (no fault injection) to induce sub-optimal
> > +	 *	backing and exercise the defrag worker.
> > +	 */
> > +	igt_subtest("fragment-threads-shared-vm")
> > +		test_defrag(fd, F_THREADS);
> > +
> > +	/**
> > +	 * SUBTEST: fragment-threads-separate-fd
> > +	 * Description:
> > +	 *	Many threads in one process, each with its own device fd and VM,
> > +	 *	relying only on the non-GPU fragmentation thread to induce
> > +	 *	sub-optimal backing. Paired with fragment-threads-shared-vm this
> > +	 *	isolates the cost of the revalidation granularity itself: same
> > +	 *	workload and same footprint, but a working set partitioned per
> > +	 *	VM instead of one indivisible VM-wide set.
> > +	 */
> > +	igt_subtest("fragment-threads-separate-fd")
> > +		test_defrag(fd, F_THREADS | F_SEPARATE_FD);
> > +
> > +	/**
> > +	 * SUBTEST: fragment-threads-idle-shared-vm
> > +	 * Description:
> > +	 *	Many threads sharing one VM, where half of them stop submitting
> > +	 *	for a sustained window under fragmentation pressure. The active
> > +	 *	threads' execs revalidate the whole VM's bound set, so the idle
> > +	 *	threads' objects are expected to stay resident - the Chrome
> > +	 *	single-VM pathology, where no BO is ever cold.
> > +	 */
> > +	igt_subtest("fragment-threads-idle-shared-vm")
> > +		test_defrag(fd, F_THREADS | F_IDLE_WORKERS);
> > +
> > +	/**
> > +	 * SUBTEST: fragment-threads-idle-separate-fd
> > +	 * Description:
> > +	 *	As fragment-threads-idle-shared-vm, but each thread owns its
> > +	 *	device fd and VM. Nothing revalidates an idle thread's objects,
> > +	 *	so its backing can be evicted and stay evicted. Paired with
> > +	 *	fragment-threads-idle-shared-vm this is the direct A/B for
> > +	 *	whether per-VM partitioning lets a cold working set go cold,
> > +	 *	with per-fd fdinfo providing the residency measurement.
> > +	 */
> > +	igt_subtest("fragment-threads-idle-separate-fd")
> > +		test_defrag(fd, F_THREADS | F_SEPARATE_FD | F_IDLE_WORKERS);
> > +
> > +	/**
> > +	 * SUBTEST: fault-threads-suspend-s2idle
> > +	 * Description:
> > +	 *	Many threads sharing a VM with fault injection queueing objects
> > +	 *	for defrag; once the defrag worker starts re-backing them the
> > +	 *	system is put through an s2idle cycle - the laptop lid close +
> > +	 *	open path on S0ix platforms. Defrag must make progress on any
> > +	 *	outstanding work after resume, and every object's contents must
> > +	 *	survive and remain usable by the GPU.
> > +	 */
> > +	igt_subtest("fault-threads-suspend-s2idle")
> > +		test_defrag(fd, F_FAULT_INJECT | F_THREADS | F_SUSPEND_S2IDLE);
> > +
> > +	/**
> > +	 * SUBTEST: fault-threads-suspend-s3
> > +	 * Description:
> > +	 *	As fault-threads-suspend-s2idle, but through S3 (deep) on
> > +	 *	platforms that support it.
> > +	 */
> > +	igt_subtest("fault-threads-suspend-s3")
> > +		test_defrag(fd, F_FAULT_INJECT | F_THREADS | F_SUSPEND_S3);
> > +
> > +	/**
> > +	 * SUBTEST: fault-threads-suspend-s4
> > +	 * Description:
> > +	 *	As fault-threads-suspend-s3, but through the S4 (hibernation)
> > +	 *	device freeze/thaw path.
> > +	 */
> > +	igt_subtest("fault-threads-suspend-s4")
> > +		test_defrag(fd, F_FAULT_INJECT | F_THREADS | F_SUSPEND_S4);
> > +
> > +	igt_fixture() {
> > +		drm_close_driver(fd);
> > +		set_fault_inject(fault_dir, false);
> > +		close(fault_dir);
> > +	}
> > +}
> > diff --git a/tests/meson.build b/tests/meson.build
> > index bb8bef0f90..a3241d26b9 100644
> > --- a/tests/meson.build
> > +++ b/tests/meson.build
> > @@ -292,6 +292,7 @@ intel_xe_progs = [
> >  	'xe_configfs',
> >  	'xe_cw_post_sync',
> >  	'xe_debugfs',
> > +	'xe_defrag',
> >  	'xe_dma_buf_sync',
> >  	'xe_drm_fdinfo',
> >  	'xe_eu_stall',
> > -- 
> > 2.34.1
> > 
