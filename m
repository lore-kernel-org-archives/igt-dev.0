Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C7C606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 10:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XxrBBzY9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 648DC11273C;
	Wed, 16 Dec 2026 10:41:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0758410FB8B
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 10:35:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797417360; x=1828953360;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=7wqceKcA8tkqHUILdohDFelQAzElQQUp0QX8sfK2xQ8=;
 b=XxrBBzY9wh1YE53t4/eGvB/0yy3YOE0QDSQPccFiND8A34nN1sNfm9X+
 RZjzjjudT6YIytDtrLLn+FMl+ul3OUzVojBSZS4ZBtd0h+wmTVTu0rK2h
 htn5l2q3TSCzap8495Tg+rjRnZiz+S7/IJWHVzqOgdbWQPbEPFqNYw1Dl
 ZNgQVc1VsMKGGRmQd5cY0zwiiQ4yJN/mAxOuA5mQ3Z54OvFdGjaf4PSqf
 zpqv3Tho/KjbRunFvuryqnvWwzAo/K8cbCaWEc37AY3J+vdBjsMsC6sbM
 J2JONMB1V6Wli1YLa+AntnB/U6Rfa+BXjY04PVzrmoc1caP8/t64PC5qi g==;
X-CSE-ConnectionGUID: cg2xgLseRqeqEFEIiJ7Ycg==
X-CSE-MsgGUID: PK7F3RWURJWKZmGLmbEdtQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6509604"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6509604"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:56 -0800
X-CSE-ConnectionGUID: 1yXulePSQ8uNyYAyfNHxrA==
X-CSE-MsgGUID: lEJKfaHcTXSHizEkRcXv1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="19033815"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:35:55 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:35:55 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 02:35:55 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.60) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:35:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qF0XQnqSyENR6WJGvXrvkoI2+3TjCe5YU4Nt+kFjQDOCSP7l43bL9Tn5yq2KzZejkBALGii0bUVTXzIXu2iXpC/o7ev/crYuMFYN5ait8Yh2yDhMYhGA9tPaib2K8u6GLRXVWkDuOYDvs4NFvm3OHOg/x6b/9Cx7L8jW4yZyGdHniGPnHBHmF4G6O10lH4ztk7Xhfj1ceHcQLUkl1UXofEJ6dPRgRIMKkrSsJ8utD1M0srV0z1Xb78lhPjUyag28hEzI/vh0M+TlMLcbJG7WUZ0kN+j6sFwc4s79z3+Crs+Ld5LBma63VOvk9tuGCHd+1GAjYNT6YRwIvX/5mvTOGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7wqceKcA8tkqHUILdohDFelQAzElQQUp0QX8sfK2xQ8=;
 b=ejdZDpye8Nbk7+s4JptHlIB3oIjjNdCcJvRGQ54/WPcuGYldhZG7+/RdPTsnI05x9pFYdRUX5bA4lu+t4BfrI4IUF7yy5FLL67fvmlmGtJel5kqoR3irO9dd5+57GhWkExpLO863Cn6tKHWzZPSImyyien+txnMS/NGzgsEgEiu+fDKbGx06SkXwj9hmT8HdX39blE22CBfYbJ2LqTMaMR94OGuQp3Xu1cJBxhulTNgZ43pN60hcciGKN4ebZX5b3cUAn+wW0IQhxOgL4hWinezU/iUqaYR2GmiGJTJSW6i/tzCORI8hxM8DWtFEjoc1iAI/wHLBy6fIMGMHAx1R0w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CO1PR11MB5058.namprd11.prod.outlook.com (2603:10b6:303:99::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 10:35:52 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 10:35:52 +0000
Date: Wed, 16 Dec 2026 11:35:46 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, <jakub1.kolakowski@intel.com>
Subject: Re: [PATCH i-g-t] tests/intel/xe_exec_reset: Wait for async GT reset
 before exiting
Message-ID: <20261216103546.w5r7vfcqrbruaruw@intel.com>
References: <20261215162003.3822637-1-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215162003.3822637-1-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: TL2P290CA0025.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CO1PR11MB5058:EE_
X-MS-Office365-Filtering-Correlation-Id: 9f4977cd-c8c4-4c7e-1473-08df5b605b98
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|56012099006|11063799006|6133799003|22082099003|18002099003|261026121527099003|261009223027099003|261022105027099003|261021121427099003|261102123227099003|261026140227099003|10067099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: Y2TmS9qgxrR57P2FmDapNqgmnkxqQ5dRLRTqMTxXZfq2FJ2N5IQNXDsoBamr+rpDZwZJTfu8nrHCULURbi0e/XgjQHEw0iWDmxFe1HhSCiVK9YSrQQS/8l+68X87/GVLBY4IqOfpwASO4TBN0yKYvX/v+KTdShqjSVH7IMcBpjN86kJ1LHWlRN10qkwHQxS5J23bAwBU4HKFMS6LF1KjNUskzc05zQPFyiN3d3dCdU2VXAfP29N7rcRGGYMsRBQptuU++BO1+1etnaxWVqC7uX2x84+yUcfTlh0bbYUHvKaxh/TRcbqPQ75EWe67BKx5qPekWt5C3zuiR0339W6NOu/63A6dFFIbHd4SW3SVjJLDsG8v/uW1fM+9vDCd23OQ2vgA6lwnH5fmGxfRwscT3bL/6TuUwOwj/q2KPF7VQyZuDV4r/3HRO0XmrXhUUoef9YrWNNd/JsBz5yKpP9S9CwvKl8weEfNKIP6WD2+KN+LbDM2TH1MS4Pqs6PWMYLAG4AfcbMNMbp5LJe6JArUaPCJrIceQTt9aGFkzZGV2IA+GqMcuSV+PaymePcoNLVGoELsawgOJvnGpj+Rl/onM90XKZayyznxhQYMDsW6Z18Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(56012099006)(11063799006)(6133799003)(22082099003)(18002099003)(261026121527099003)(261009223027099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026140227099003)(10067099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SGNZMTEybmhrdFFKWlUydTJYT0w4WWpsOG05SXZUTlJvOTVrNzFQTGJFSTZL?=
 =?utf-8?B?T2ZvWXVEb3M1VWtDWFh0dXBRc1JGaWJQc2drd0d0M0FhME44Y2FaWktiTzIz?=
 =?utf-8?B?Vi9YSUR0SkhXbWMwdG5DYmZXN2VPd014UnRndXlaMXpNdDF5c2N1WklReUdt?=
 =?utf-8?B?V3NsbkJHak43Mlc0SHFCYTRzMmRCVVJBMmRqcUVIU2FMVDB4eUFVTkYrcUpZ?=
 =?utf-8?B?akk2UUpIMzRXRXQ1Qlg5WjlwTnBHVC92ZURFVkhmSS9aL29HU3lhYUxSOHY1?=
 =?utf-8?B?aW03bHJsVVVld3Z1TWczT21VVFZ3R0lMaXdaeEZQbjRZazNDNEVWcVJIQWg2?=
 =?utf-8?B?N2xxUXp0YytLbnIyR2YwbUpSdkxpbVNWejY1Uk1iRGdGMnpzMEpESUd3cUli?=
 =?utf-8?B?ZitxSStHNHp2U3F3QkZGRVBnbHZtbnVhOGlCT1k2Nlgxd05NdFdzZGYzWnBU?=
 =?utf-8?B?Qk5KeFBsVG10ZVBZZmtoczRVWVdNODBodGc4SkQxRFFoNUhOM2UwN2RNeEda?=
 =?utf-8?B?ZGtKWmZ6cGpoRHRPQmtpNXpwRnNsYXVGSU5ERkQ2alJkTFM5SWhaakxDaDJI?=
 =?utf-8?B?OFJIbFI4bGlUb0RNeStXQ3dMb1NPajNIb29kVGJLN3VVS3pFN3RqbTFFZzlJ?=
 =?utf-8?B?OENTMmRJbDFVQjFpSGRVMWZkZVI0ejRDRmZYRFp6VUJhT2dGSU9BTEF0QnF1?=
 =?utf-8?B?TUFYN3U1RGI3WFBNWlhoYXRKemU1dkEwNENkb0QwS3cxbk5ySkdndGtPNFhI?=
 =?utf-8?B?Z2pCVE9QTmtBUTRYNmZLVTFvdmtCeFFhTS9DODd6VjhmQnBYbkEvcWZsNWZ3?=
 =?utf-8?B?bEFSZURac2hybDJiTXZGYzlLQkZ6RXp6WkU2VjRZV1JwVDNrbHFyOVVrbnRh?=
 =?utf-8?B?TjJSMW5ZZG5SWEdRdm0yR2llV29YUGZSZlZKdGkwK3VZRGF3V0lIM053M0dy?=
 =?utf-8?B?bnhqbFI5b0pORXg5Qyt4S3VXNDdsQjV1UTgwS2wwRG0wRXg1YWRXVjc1bHJF?=
 =?utf-8?B?ODU0dElEbG5iZFJVNGw1SWQ2NkpPZUY5Y1FDV3E2SzBXc29WWTFoNG00NHRu?=
 =?utf-8?B?bFFaOTZjZkY4cnFLZ3lKNHhkNytxVHVLZlN4dmlqcHU0Zml5R0hKaU9zRWVr?=
 =?utf-8?B?bk5xMGd0emRqanRyVDc3SFhCdVQ4V3Q0UDE4TkVCRDVjc0RyQWhZUkIrbldT?=
 =?utf-8?B?dEN4T2dkZkxrNUdoRmxKOUtWZUZRellmR1NuMUxGSW1UY2VxV2FCdUdjWXQv?=
 =?utf-8?B?TGZaME5nTTB0bERyVCs3RkVlc1pRWjFldzNscjZnbFlDYlJ6Z2JlTXpPcURJ?=
 =?utf-8?B?T2pHM29rWGd0TlJyV0FBZmgwNTNrYWkyb1NYVWt3a2JwY1FKNXdSR1ZhOHp5?=
 =?utf-8?B?ZVNoOVg2K0hLblpORk15WXl3NVBJY0NwVEMwcUc3THkrWHFmbUFONm5xVXJT?=
 =?utf-8?B?Z1BLN1QzbHNicHFiVTErYnFLeTEyTEhNcGRhYjMwY0NFSVdCTWJybWNEYTBT?=
 =?utf-8?B?ejJyaHpPYlNzOUV1b1BTSXdJTFBXQlRZL3VMem9LZ3VBWCtCSUM4UmhtWmlz?=
 =?utf-8?B?WklWYVVHZU9NOTNqK2Q5TVRzNjJPVGk3QzNaKzAxNmlzQ0pMU1M2c2RRWDVV?=
 =?utf-8?B?WDh6YW52bnpHZnIzODlDS0xXazRQb3U4TldMWkZ4SVVqUmlUNzNJd29KMTlB?=
 =?utf-8?B?cHlUUE9lSVVQM3UrTVRGM3FWTVk5M0tEaFRmc1dmaXQrRnNocDJuNUdVSlB1?=
 =?utf-8?B?aWFkcm44SFFXNkRZWTFCRTlEbk5ROURzM1pDaGpja1NRVjRQVDJRZzRWdWY2?=
 =?utf-8?B?WmYwNnFhQ28veHBhdWtYR3BFNTVhdVB6NHJGMXhNRjdmTWlBY2NwMzZhQnk1?=
 =?utf-8?B?N0Ixai9JYnJ6YmZpaFhYa29lT05TaFRWZGhtalhsUkh1QnNOMnRRQ1UwT01z?=
 =?utf-8?B?TnpHbDJKOUllcWlEZlo3bFg1cmhUYzdiODZsYkMwVVVLQ1NTMVhnYjR5VmNM?=
 =?utf-8?B?dnlkckluUm5oVjNBcjZTdXQ0TmZyZmlnWGZFSjhRUG1ka2F4L3dJTmJkK3M2?=
 =?utf-8?B?R3k3WncwbWtXTzIwK2w5RmY4UUlQUjdQMEl1ZnR4RTdmS2ZCNGNZYVFLc1hI?=
 =?utf-8?B?TGUyb3ZIVEhWMTk2cmU3V1F5YUljRnE0Y3M5MkxvRkNQK0pHdG9tVlR0b05K?=
 =?utf-8?B?L21reWtXUG1KS0Eyd1IvS3Y1MWFWS3FoS3o1ejU4MjNvdFZHYWVnaDBHWmR3?=
 =?utf-8?B?M2wrMmZ2VHNRcXhUTXNIczN4VEJBWVZBTDJzQWFDWFJWNmVhWXJncy9OTDhJ?=
 =?utf-8?B?bjNGbnJGN0tIWW9LYmV5ZVdqS3JkOHBmbnNPZG8vam1OeHRSSTVPMXgzZ29W?=
 =?utf-8?Q?MMSebP/uTLray2ZQ=3D?=
X-Exchange-RoutingPolicyChecked: LArDflWL7km3htQP4Y22BgHLU/yigzJ1DUlGR1+JcIngN9XYNCuHwWn2+xY5g9RhvK2y8JSBrcmnusp4P9yeDzel/cIhjGzRhxvlXZMf5pSpIj2GdCmACmkk/kQAbDs8aisXdq8VPUFk63CY1dqLTVZkNs3742YKKx7z/VwrWoXgh9kTkpJI/wV3OQTgSFqyLheBhERM7riJnvubTYRZRzk1YB5IsZNmDW120fAex7fcGtkdg7sSn/NH1KEoApsrB7NRsOjtNkRIMJ9aIT6nEdz4r5vSh1YAofTjUZTs3f5AhAe8cVbH0kjrCpHvpw+ParEOAixNGM47pUkJhZvGsA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f4977cd-c8c4-4c7e-1473-08df5b605b98
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:35:52.2832 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5EHTJDXuPCPVjC7i0/hh6+lXRZyOUbTodaLJHUImv5uVOmt+7SYu5q9jsyTOZkM4x1pAMPjci8xUWvrAtXeXDUvsjhADgN4RouQNGQtWhNA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5058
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-15 17:20:03 +0100]:
> The gt_reset() helper periodically queues asynchronous GT resets.
> After its threads are joined, the final reset may still be queued or
> running when the test exits, which may impact subsequent tests.
> 
> Issue a synchronous reset after joining the threads to wait for the GT
> reset worker to finish. This may trigger an extra reset if none is
> pending, but leaves none pending on test exit. Skip this for
> RESET_SYNC_MODE, where resets are already synchronous, and
> FAULT_INJECT_STRESS, which may wedge the device.
> 
> Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9975
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Suggested-by: Piotr Piorkowski <piotr.piorkowski@intel.com>
> Cc: Jakub Kolakowski <jakub1.kolakowski@intel.com>
> Cc: Piotr Piorkowski <piotr.piorkowski@intel.com>

Nit: Suggested-by usually goes before Signed-off-by.

> ---
>  tests/intel/xe_exec_reset.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/tests/intel/xe_exec_reset.c b/tests/intel/xe_exec_reset.c
> index 2dda4a907..923df21ca 100644
> --- a/tests/intel/xe_exec_reset.c
> +++ b/tests/intel/xe_exec_reset.c
> @@ -1031,6 +1031,9 @@ gt_reset(int fd, int gt, int n_threads, int n_sec, unsigned int flags)
>  	for (i = 0; i < n_threads; i++)
>  		pthread_join(threads[i].thread, NULL);
>  
> +	if (!(flags & (FAULT_INJECT_STRESS | RESET_SYNC_MODE)))
> +		xe_force_gt_reset_sync(fd, gt);
> +

This looks good. force_reset_sync doesn't queue a new reset if one is
already in flight, and then waits for the reset worker, so the last
async reset is always done before the test exits.

Optional: if the test fails before this point, the pending reset can
still leak into the next test. Doing the sync reset from an exit handler
would cover that too, but it's not needed for the CI failure this fixes.

Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
>  	igt_info("number of resets %d, submissions %d, submit fails %d vm_recreate %d\n",
>  		 num_reset, num_submit, num_submit_fail, num_vm_recreate);
>  
> -- 
> 2.53.0
> 

-- 
