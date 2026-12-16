Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F145606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 09:27:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EwNg42t6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D7B7210E05F;
	Wed, 16 Dec 2026 09:27:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E03C7112619
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 09:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797413200; x=1828949200;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=bk9Q0DKNFvn4EHa9TKDpIWm3MbG+90ArT99uw+G7JZU=;
 b=EwNg42t6ZjWZR1TPzgm8HT3E2948Y55sLnhDJAiRazi+xlJ58QpV0FqW
 HxO902LziLOZ2FTE/T8LW2jdkpZUKDyFQHtS9BGtaisr1mX+OG4qH2Syw
 1QYwxKaLCq2WwH3jX6fPX7IdfJKKUMbIOjavVDML47cb4y5GQxol+uQp3
 UWXO8fHo3KN8KwXXrZMr7qmT9ZQhZB4GI2eTt8GMPOI858NyPHmGPUMTG
 bGzTwwzEV0Xu7b4KJy2+gWyjeGbyLp+BWDK17RzZ0nRIGeA4TXo4SPGhG
 ib0egFx4E4kd1pf4Xtqynkjluyw8JjOcDjB7CbOnPng4d+I8QS952P4we Q==;
X-CSE-ConnectionGUID: 0u5uLFzhTRWgsI/GNHdtfw==
X-CSE-MsgGUID: SfIcw8TwQgyqQjw2jl1+9w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6531627"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6531627"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:26:39 -0800
X-CSE-ConnectionGUID: dVIOo/ZISCOEtFjHf/3X6w==
X-CSE-MsgGUID: 5k+R88LFSReQKJLy3JVb+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="8819242"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:26:38 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:26:38 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 01:26:38 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.20) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:26:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fa+5ldQbQtMcmXLi7lYk02+zFZiDYsMxlwQsrs851yGbLIjm7wspr3NDFV7SBo+LkbXS+Cb+UFz56zu/rd1U5MiYDKQdOOxVmKSWM6OcLsBvtKDbJy+I90Pv9onO6b6GANuAaxcEFFR9aLUBRwy2ajbybulCnFuLM9kM2M4v61E8u+G3Kv0k017em911nOZErB/uuwA9EkDgCLADgt/MzY6wPxJDYzjWNjIhtiz40ppsOAGCiR1YxAILCgB2LcmoAfW+elQFaaOA2k9SQjq7HNI8e2YoRzBAyIlEVVFU1i6rTjZVQjOEbgZO7GPlVeMrrwhO5JLy+dkLBKdSFahGpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bk9Q0DKNFvn4EHa9TKDpIWm3MbG+90ArT99uw+G7JZU=;
 b=DgDLRcggTs3sxdEWrjoiORYcmgF9bSxxE6Jji8Utd0QAHcC390/Md79hWWNODoY58lte+fFARaVAue91L5n9DeF0ttV067MEHy6i8J9PyjvPZMSIxGdh/jXFssSrz8EphdsGiCijyrc5AbbUZ3CH6Qn9cc03+bbiOKzmB+7GbSpvW5Fp/rG3XKQ1CpSKr8Qre4EhtqzI6RWRLYHB/e8q/TOyUHC739sIuKp3+bsWtuRowuekbatNdA8RTd44jUtkk+Gdz5cYMeU7iArVbDTvVbirZDwTrU/I9blpowhZPsyRYfD4h3aEL/6ndqWbZtO+FXgqu1LeJW0+aN3LB5Uwgw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by PH7PR11MB7049.namprd11.prod.outlook.com
 (2603:10b6:510:20c::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Wed, 16 Dec
 2026 09:26:27 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 09:26:27 +0000
Date: Wed, 16 Dec 2026 09:26:17 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v3 1/4] lib/igt_macros: Add dependency-free header
 and use it for ARRAY_SIZE
Message-ID: <cqidmfqebzvo7vcycammtoqnsk2ruh4zpqahjea7yn4t37myxs@lunokduttryt>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
 <636629d2b7da6fde9c6de8530a1f7ff074f89367.1797328495.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <636629d2b7da6fde9c6de8530a1f7ff074f89367.1797328495.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: VIVP296CA0098.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:35b::7) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|PH7PR11MB7049:EE_
X-MS-Office365-Filtering-Correlation-Id: 5deb5af3-0cb7-4ab8-61f4-08df5b56a919
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|261102123227099003|10067099003|56012099006|261022105027099003|261026121527099003|261028144727099003|261022075727099003|261022113327099003|261026140227099003|261021123027099003|261021121427099003|6133799003|11063799006|4143699003|261009223027099003|3023799007|27256017;
X-Microsoft-Antispam-Message-Info: ykH/Iz65QVfdF5x+h3WNw+WXVwUhckrENBz+rV96C3b1YBXyxyfcpp7HOZbuGJhOq8AechEx1s0fdGEykOxf0SvRuaDDV5I+fJjQ/MfQbad2yJN/vMdqZsAUJdnOuduhnt9wIWUtzxWNO5jqfHaaXYXIU5Sy5YbdsRcxY71F0tc724env9vBqo9bO2reJknmu3fyVzL6P3nIbfBNpCvPX67yivpH65lrrQt3YrpGMs+mDuD6LoudG1hNYcqF9y4QsXnLvM/O8cEQSYMZxjxemP3pNVhEtFAVg+Ra5VIXEvUyxWYF70MH2xA+Hdop8NZTlW6x5+eLWPiGDRBH0Ey5fNY65A/UWBTW5dZrRoRiCRgwGy2e5VjJ/2hRU08Nx2X4I4xqHYIwQjFTCppmrAPXXAUNkDANxjMfuDcRgorrp0f2CdamU19MAhpjN3vfmoifxk44/6IqmUw6azYYbY2dftHIcYpfY5kTdzpxqJO4vj7m+hxaJaDQPitgzbT4LYttG+GKpVa+KEOA0Wqpp/4sKjb+JLtQbi8dce55jKJz25a6x36M2XFLL+cTDXoG5V76BIodkWq+YPzJj8ZMpEesgg5xmqELppSsR2acLfSIlvU0aPxKJB2L66vP92z3goVIw04I6eKiftRQkBrFPFpfVAXa8IyoSdaXWxN4QgL79PBy6vM7zLm8t2jt8eB/SBg5ZsCYhoCA9AeF+N0r+SnwKg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261022105027099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022113327099003)(261026140227099003)(261021123027099003)(261021121427099003)(6133799003)(11063799006)(4143699003)(261009223027099003)(3023799007)(27256017);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eXNuYmovLzB5NTkrK3NmZGs3QURCblg1dzRsZ1dlUWhFNnRabXBRVVRqZGVK?=
 =?utf-8?B?aWRvK0FpT2VqRTlsT3FiM2NJVWZPTDRKbWh4VDUrMGVtK1VMczNRb0FmalVF?=
 =?utf-8?B?QmM4SkFOTG9EZ01YV1ZZWlloME1yVWErMDlOdFhROVpGMmY2YXgxVFZOWlh4?=
 =?utf-8?B?NG1zU1hOYysvNEZMOEZpVjE3WkpwQ1VXWkJUdCtKZXgwcTVSZ3BxQ3B4TStF?=
 =?utf-8?B?R1NFeC8renZzaXJzSExFT2poMEsrcm40ZjYwUHNFWTlZdXRTU0Y4RDRaeGds?=
 =?utf-8?B?bVE5QXM4WVpXWHlCRjV3bEJlMVJIRy9TRmJ0YllMc1Y1cm5icGJhbEVSMnVj?=
 =?utf-8?B?VVpqL0l6aTUvNTFiMjE0emtrMFd6dXFrWkpGMzBkcVJManQ4TWliZ3JmcTlT?=
 =?utf-8?B?WEZIdXJ0TFZHRzU5TnJJRkhnMHZnZzNKZERCdVNVMjZXN25YWVFQdC82ekJD?=
 =?utf-8?B?bjJXVVVsY0k5c0dzV2lWS1lYVUViWmNnQWtNSnhPSU9aYmJJNlQ1ZDJ0S1d5?=
 =?utf-8?B?S29JM0dwYzNLMzJSdDFuUExseGVUZVlqamcrUW9nR0JaVXFlTERrUTJRN2ZW?=
 =?utf-8?B?VmQwb3FHZ0lENVc4MS9zTkY4Vmhtb250KzFuRmhuVU5kQUY5STVBVUdpUlEz?=
 =?utf-8?B?VnBPWGNKOVo1ODZvcEdBVXJQMFYrR240eS9keDlPZEdZVVRkS1FUNmNmK3Vk?=
 =?utf-8?B?QnZ6eUhiV2JnRlhiMEhuWTcwYklmcWU5MW55TjUwdUpqQXJMU3g2SDE0ekNK?=
 =?utf-8?B?WTJJNVp3UktSaGRhTzFHOXF6eE9jR3luV2FxSWVjcWFVWFJSU1JENmZYWTdp?=
 =?utf-8?B?V01aMEk4V3NFeUl4VE8vZkE1NnRJVkorVjh5RmcyZDNnNW9NWCs4OC9WN3FE?=
 =?utf-8?B?cVI5Y2ZmMy9oYlFUN1p2NUZxSzAxMTBpVUFhR1BZem82YUdQaDlubm03MHF0?=
 =?utf-8?B?UmduaGpSMmZkUThHSUxCTFRhdEQzNlhRRTRjU3JvMFFRUy82SzlqeDdFcXJL?=
 =?utf-8?B?TUNRcXhDUmpkTHh2M2hMVFF3V0lEckxlMFdqZnFEbG9YRmJaa2dCSXJ3Y0d1?=
 =?utf-8?B?TUhFdmZiVTJuSWpvQXd1UzFtOW1vaVlyQWVjYlZyenc1NkJzSXZ0TWlVeEpi?=
 =?utf-8?B?K3BlQnRoY3VLbkhvQXhJRHNzdEtQQ01qNmxMcEh2RVc3dE01TmczQnBySmN6?=
 =?utf-8?B?L1NPN1QrU3hMOUU4Rjl5S1cwM1JzZ3o5NjV4Q1JrYzJBNU4yanRZeEVzZ3Vh?=
 =?utf-8?B?M0RidDNJSE5LVy8vSXlYZ0dXZU1xdlptTy9OVkdBdXR0SVRRQ1YxU2tFbmRk?=
 =?utf-8?B?M29ZZTZBamM0Q3ltT3ZsdnY2ZFdzcDVRY1FtZHFpZk5NWExsQzk2V296bm0y?=
 =?utf-8?B?NUV5ZGFhU1ZYL2xmZ3FlNitSWlFLMnBLQmxjWHB4MUNhMk9YbTNueTJnSEtj?=
 =?utf-8?B?YXJreEZFeUppU2duSXNTRTErVXZqOTdLeWR5dnBpb2NMRFl0c1l6Q2tiNHFX?=
 =?utf-8?B?bDh6NGRkVjVEc2xtTlNKUWNvdE1pa2htUVB1bzZjNG83b0xXMmJhUTJpdktG?=
 =?utf-8?B?cHRoc2t6NnVnQythY0lpbndDYTFYYmxpZ3lQQ2VYR2VLL1llMDJHeUpEQkV2?=
 =?utf-8?B?Y0tKdjZ2c1ZZY1I1NjlGY3FTcVlBVklWUElKcmlhZXE5elBaM3BoelBEV2RR?=
 =?utf-8?B?eVpCRkRxUW1jckJEU1k5UURXaGozcHlYYzNsUENpUE80b0NRUUo5U0VLeENG?=
 =?utf-8?B?WVhad3lXc2czWlVqSHNMRWw5Y25TV1Bad1dVYlc4N1NDalZqVlhlTjBDWE9R?=
 =?utf-8?B?akJrMzR5TEtWQ2VBNnVYVjY0bWNIaS9DZ09LVW1pSDkxR0lHYlFSWS9pVXE3?=
 =?utf-8?B?b3ZaUk1iWUdKZjJLNGpCL21neEg5UlA4cGp3U3BuOFBEY21ERU82QlJmZ0Vy?=
 =?utf-8?B?ZkpJVUM3SDJSNHFyREhiZzcxTlhPL2N6QmRYd09VcE50TE1KRW95YVdjOXFE?=
 =?utf-8?B?V2tUTEZKSkh6cGVEVXdDWGpvSU4yakg3aEJBTW5CQjVuQ2JXRmttT0NzMXl3?=
 =?utf-8?B?ZllubThrR21PeU1KSFR5bms0cVhFeHJSVHZNS05CdURlcUNhQm9KcTZrWGMr?=
 =?utf-8?B?eFdFcXZIVkt6NkJzK04vaWZCZ1lVQXZRbjdpSjdWQVlxSVVDbklMa1pLZk5k?=
 =?utf-8?B?YmFaeVB3RzdJeDMwL0hibmlBRmM1VTE0Z3V3S3JaVWxmOEFNZzZ1cUMyYVZo?=
 =?utf-8?B?ZzFhZUxCWFZ4cEtrZldHdXAxakxnRXUyRzlvMGF6T0toY3YyR2NLUm1uS0s1?=
 =?utf-8?B?cGdUOVp3Q2E1Q0diem9SKzVSMXBXOXZUZTEzK1BUOXdBWEJSWWtYaXJiOTJV?=
 =?utf-8?Q?o+04BRKYkZJ7kP+0=3D?=
X-Exchange-RoutingPolicyChecked: nuWAweagFe+og6M8NyXnuRPR/KuYTTm810SQ66BVCeg6ULMVl5dQdaYkMPI8fBMACtsNETMdJSY3ALrhhaYLZG4yYpEXah6K5VJTnyiGFXqZbPJZOsLS4VP5kdw+OOjHS0bFW3hJDWhr8zhmM/jsfADRUpUKWVDIW74zA0Rv3WTDh+sritbldKhd2yFG1ufouFVc/hkJu6aHvhKrMIvVXF+6p33+a/4evZlxJkMzlzi24KE/MY6O80fzKfCrKNCzsLhRX+r9eFEvgaapeeRPhfJbMRNHXyJegFbbVJxKOvgfUWTiMfm5QLgyfoBNcGF+UcTtt7qWMfEFJdYB34xNbQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5deb5af3-0cb7-4ab8-61f4-08df5b56a919
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:26:27.4368 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9UzupS2Mw3OUvFlzsYWh/3yFwKmOyX6Drx8zvolngoIPWi4735nMy7HovoqG/VcHRNZZcAadOLKZGm0SJrd3EeVMmPyT3bDHbU5h41Lkhi4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7049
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

Hi Sebastian,

On 2026-12-15 at 11:12:53 +0100, Sebastian Brzezinka wrote:
> ARRAY_SIZE() lives in drmtest.h, which drags in xf86drm.h and igt_core.h.
> Tools and small library objects that only need the macro have worked
> around this by defining their own copy.
> 
> Add lib/igt_macros.h as a home for pure preprocessor helpers. Move
> ARRAY_SIZE() there.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  lib/drmtest.h                        |  9 +--------
>  lib/i915/intel_decode.c              |  5 +----
>  lib/i915/perf.c                      |  3 +--
>  lib/i915/perf_data_reader.c          |  2 +-
>  lib/igt_drm_clients.c                |  5 +----
>  lib/igt_macros.h                     | 28 ++++++++++++++++++++++++++++
>  lib/igt_map.c                        |  3 +--
>  lib/tests/igt_stats.c                |  3 +--
>  lib/xe/xe_oa_data_reader.c           |  2 +-
>  tests/amdgpu/amd_mem.c               |  6 ++----
>  tools/cnl_compute_wrpll.c            |  2 +-
>  tools/gputop.c                       |  3 +--
>  tools/i915-perf/i915_perf_recorder.c |  2 +-
>  tools/intel_gpu_top.c                |  3 +--
>  tools/intel_reg_spec.h               |  6 ++----
>  tools/skl_compute_wrpll.c            |  2 +-
>  tools/skl_ddb_allocation.c           |  3 ++-
>  17 files changed, 47 insertions(+), 40 deletions(-)
>  create mode 100644 lib/igt_macros.h
> 
> diff --git a/lib/drmtest.h b/lib/drmtest.h
> index 012de9dee..6e556df45 100644
> --- a/lib/drmtest.h
> +++ b/lib/drmtest.h
> @@ -37,6 +37,7 @@
>  #include <xf86drm.h>
>  
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  
>  int __get_drm_device_name(int fd, char *name, int name_size);
>  
> @@ -83,14 +84,6 @@ void __set_forced_driver(const char *name);
>  
>  unsigned int drm_get_chipset(int fd);
>  
> -/**
> - * ARRAY_SIZE:
> - * @arr: static array
> - *
> - * Macro to compute the size of the static array @arr.
> - */
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> -
>  /**
>   * ALIGN:
>   * @v: value to be aligned
> diff --git a/lib/i915/intel_decode.c b/lib/i915/intel_decode.c
> index 0b404ae53..330174b58 100644
> --- a/lib/i915/intel_decode.c
> +++ b/lib/i915/intel_decode.c
> @@ -30,6 +30,7 @@
>  #include <string.h>
>  #include <xf86drm.h>
>  
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "intel_decode.h"
>  
> @@ -84,10 +85,6 @@ static char saved_s2_set = 0, saved_s4_set = 0;
>  static uint32_t head_offset = 0xffffffff;	/* undefined */
>  static uint32_t tail_offset = 0xffffffff;	/* undefined */
>  
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(A) (sizeof(A)/sizeof(A[0]))
> -#endif
> -
>  #define BUFFER_FAIL(_count, _len, _name) do {			\
>      fprintf(out, "Buffer size too small in %s (%d < %d)\n",	\
>  	    (_name), (_count), (_len));				\
> diff --git a/lib/i915/perf.c b/lib/i915/perf.c
> index 9eb1141d4..461501cc5 100644
> --- a/lib/i915/perf.c
> +++ b/lib/i915/perf.c
> @@ -68,8 +68,7 @@
>  #include "i915_perf_metrics_acmgt3.h"
>  #include "i915_perf_metrics_mtlgt2.h"
>  #include "i915_perf_metrics_mtlgt3.h"
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> +#include "igt_macros.h"
>  
>  static int
>  perf_ioctl(int fd, unsigned long request, void *arg)
> diff --git a/lib/i915/perf_data_reader.c b/lib/i915/perf_data_reader.c
> index 2272ae2c6..1a555589b 100644
> --- a/lib/i915/perf_data_reader.c
> +++ b/lib/i915/perf_data_reader.c
> @@ -32,12 +32,12 @@
>  
>  #include <i915_drm.h>
>  
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "perf.h"
>  #include "perf_data_reader.h"
>  
>  #define MAX(a,b) ((a) > (b) ? (a) : (b))
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
>  
>  static inline bool
>  oa_report_ctx_is_valid(const struct intel_perf_devinfo *devinfo,
> diff --git a/lib/igt_drm_clients.c b/lib/igt_drm_clients.c
> index 94e27f84b..5b7b9ba39 100644
> --- a/lib/igt_drm_clients.c
> +++ b/lib/igt_drm_clients.c
> @@ -19,10 +19,7 @@
>  
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
> -
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
> -#endif
> +#include "igt_macros.h"
>  
>  /**
>   * igt_drm_clients_init:
> diff --git a/lib/igt_macros.h b/lib/igt_macros.h
> new file mode 100644
> index 000000000..546fb8d9a
> --- /dev/null
> +++ b/lib/igt_macros.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef IGT_MACROS_H
> +#define IGT_MACROS_H
> +
> +/*
> + * Dependency-free helper macros.
> + *
> + * This header must stay free of any #include of other IGT or system headers
> + * so that tools and small library objects can use these helpers without
> + * pulling in igt_core.h, drmtest.h and friends. Only pure preprocessor
> + * helpers belong here.
> + */
> +
> +/**
> + * ARRAY_SIZE:
> + * @arr: static array
> + *
> + * Macro to compute the number of elements of the static array @arr.
> + */
> +#ifndef ARRAY_SIZE
> +#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> +#endif
> +
> +#endif /* IGT_MACROS_H */
> diff --git a/lib/igt_map.c b/lib/igt_map.c
> index ffa1e6bea..e5e434aa8 100644
> --- a/lib/igt_map.c
> +++ b/lib/igt_map.c
> @@ -35,10 +35,9 @@
>  #include <assert.h>
>  #include <stdlib.h>
>  
> +#include "igt_macros.h"
>  #include "igt_map.h"
>  
> -#define ARRAY_SIZE(array) (sizeof(array) / sizeof(array[0]))
> -
>  /*
>   * From Knuth -- a good choice for hash/rehash values is p, p-2 where
>   * p and p-2 are both prime.  These tables are sized to have an extra 10%
> diff --git a/lib/tests/igt_stats.c b/lib/tests/igt_stats.c
> index f4c09e22f..f61ea94cf 100644
> --- a/lib/tests/igt_stats.c
> +++ b/lib/tests/igt_stats.c
> @@ -23,10 +23,9 @@
>   */
>  
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "igt_stats.h"
>  
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> -
>  static void push_fixture_1(igt_stats_t *stats)
>  {
>  	igt_stats_push(stats, 2);
> diff --git a/lib/xe/xe_oa_data_reader.c b/lib/xe/xe_oa_data_reader.c
> index b463f63c4..125dda7c5 100644
> --- a/lib/xe/xe_oa_data_reader.c
> +++ b/lib/xe/xe_oa_data_reader.c
> @@ -15,12 +15,12 @@
>  
>  #include <xe_drm.h>
>  
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "xe_oa.h"
>  #include "xe_oa_data_reader.h"
>  
>  #define MAX(a,b) ((a) > (b) ? (a) : (b))
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
>  
>  static inline bool
>  oa_report_ctx_is_valid(const struct intel_xe_perf_devinfo *devinfo,
> diff --git a/tests/amdgpu/amd_mem.c b/tests/amdgpu/amd_mem.c
> index 310ddf1a2..dd5220aac 100644
> --- a/tests/amdgpu/amd_mem.c
> +++ b/tests/amdgpu/amd_mem.c
> @@ -37,13 +37,11 @@
>  #include <sys/prctl.h>
>  #include <pthread.h>
>  
> +#include "igt_macros.h"
> +
>  #define GB(x) ((x) * 1024ULL * 1024ULL * 1024ULL)
>  #define DRM_GEM_MAP_SHIFT 20
>  
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(x) (sizeof(x) / sizeof((x)[0]))
> -#endif
> -
>  static void test_mmap_large(amdgpu_device_handle dev);
>  static void memory_alloc_all(amdgpu_device_handle dev, bool userq);
>  static void amdgpu_memory_alloc(amdgpu_device_handle device, bool userq);
> diff --git a/tools/cnl_compute_wrpll.c b/tools/cnl_compute_wrpll.c
> index 9caf69f13..fcea58592 100644
> --- a/tools/cnl_compute_wrpll.c
> +++ b/tools/cnl_compute_wrpll.c
> @@ -31,7 +31,7 @@
>  #include <string.h>
>  #include <math.h>
>  
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> +#include "igt_macros.h"
>  
>  static inline uint64_t div_u64(uint64_t dividend, uint32_t divisor)
>  {
> diff --git a/tools/gputop.c b/tools/gputop.c
> index fb1ee0fcf..6b3b95003 100644
> --- a/tools/gputop.c
> +++ b/tools/gputop.c
> @@ -29,6 +29,7 @@
>  #include "igt_core.h"
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
> +#include "igt_macros.h"
>  #include "igt_profiling.h"
>  
>  enum utilization_type {
> @@ -42,8 +43,6 @@ enum intel_driver_type {
>  	INTEL_DRIVER_UNKNOWN,
>  };
>  
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
> -
>  static const char *bars[] = { " ", "▏", "▎", "▍", "▌", "▋", "▊", "▉", "█" };
>  
>  #define ANSI_HEADER "\033[7m"
> diff --git a/tools/i915-perf/i915_perf_recorder.c b/tools/i915-perf/i915_perf_recorder.c
> index 3f3692dc8..e8842c5b3 100644
> --- a/tools/i915-perf/i915_perf_recorder.c
> +++ b/tools/i915-perf/i915_perf_recorder.c
> @@ -50,9 +50,9 @@
>  #include "i915/perf_data.h"
>  
>  #include "i915_perf_recorder_commands.h"
> +#include "igt_macros.h"
>  
>  #define ALIGN(v, a) (((v) + (a)-1) & ~((a)-1))
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof((arr)[0]))
>  #define MAX(a,b) ((a) > (b) ? (a) : (b))
>  #define MIN(a,b) ((a) < (b) ? (a) : (b))
>  
> diff --git a/tools/intel_gpu_top.c b/tools/intel_gpu_top.c
> index 6155272eb..4b94de998 100644
> --- a/tools/intel_gpu_top.c
> +++ b/tools/intel_gpu_top.c
> @@ -49,8 +49,7 @@
>  #include "igt_perf.h"
>  #include "igt_drm_clients.h"
>  #include "igt_drm_fdinfo.h"
> -
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
> +#include "igt_macros.h"
>  
>  struct pmu_pair {
>  	uint64_t cur;
> diff --git a/tools/intel_reg_spec.h b/tools/intel_reg_spec.h
> index af396a294..b8c6d9e99 100644
> --- a/tools/intel_reg_spec.h
> +++ b/tools/intel_reg_spec.h
> @@ -24,6 +24,8 @@
>  #ifndef __INTEL_REG_SPEC_H__
>  #define __INTEL_REG_SPEC_H__
>  
> +#include "igt_macros.h"
> +
>  enum port_addr {
>  	/* Negative port numbers are not real sideband ports. */
>  	PORT_MMIO_32 = -127,
> @@ -77,10 +79,6 @@ struct reg {
>  	char *name;
>  };
>  
> -#ifndef ARRAY_SIZE
> -#define ARRAY_SIZE(x) (sizeof(x)/sizeof(x[0]))
> -#endif
> -
>  static inline void *recalloc(void *ptr, size_t nmemb, size_t size)
>  {
>  	return realloc(ptr, nmemb * size);
> diff --git a/tools/skl_compute_wrpll.c b/tools/skl_compute_wrpll.c
> index 0e5965cf8..7b6913516 100644
> --- a/tools/skl_compute_wrpll.c
> +++ b/tools/skl_compute_wrpll.c
> @@ -30,10 +30,10 @@
>  #include <stdlib.h>
>  #include <string.h>
>  
> +#include "igt_macros.h"
>  #include "igt_stats.h"
>  
>  #define U64_MAX         ((uint64_t)~0ULL)
> -#define ARRAY_SIZE(arr) (sizeof(arr)/sizeof(arr[0]))
>  
>  #define WARN(cond, msg)	printf(msg)
>  
> diff --git a/tools/skl_ddb_allocation.c b/tools/skl_ddb_allocation.c
> index ff4c0aaff..3fb308ca8 100644
> --- a/tools/skl_ddb_allocation.c
> +++ b/tools/skl_ddb_allocation.c
> @@ -27,6 +27,8 @@
>  #include <stddef.h>
>  #include <string.h>
>  
> +#include "igt_macros.h"
> +
>  /**
>   * container_of - cast a member of a structure out to the containing structure
>   * @ptr:	the pointer to the member.
> @@ -46,7 +48,6 @@
>  
>  #define I915_MAX_PIPES	3
>  #define I915_MAX_PLANES	3
> -#define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]))
>  
>  #define for_each_pipe(p) for ((p) = 0; (p) < 3; (p)++)
>  #define for_each_plane(pipe, p) for ((p) = 0; (p) < 3; (p)++)
> -- 
> 2.56.1
> 

LGTM:
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

-- 
Best Regards,
Krzysztof
