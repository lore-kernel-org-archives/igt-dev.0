Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E42606A32C
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 08:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nxOYOeVU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C5DA10E260;
	Tue, 15 Dec 2026 08:59:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C019F10E260
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 08:58:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797325091; x=1828861091;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=75rrO4d3WqqWCay2kN4F0Lq4cbPowKke7vscRX2akXw=;
 b=nxOYOeVU7IYs76yMetv0dXmmhIiFarwcagaDereA8lmaxpXdoLh2jr+9
 FsMShpOYs0y5gT2DL4cJ33c9oNabqrrd3uMMAMXRogNEZJ4z9qxxVChVC
 WSj/EJX8kTSKHiV/82IRHy27acULdmm7Z6fCf2tlctcmz6IchAlBoEvSX
 M/qKsgUanTHSWozc88GmFQlyQmw9BZA6pTIL3v2fsylc766KXRi6YV7yh
 uDBDbnlaJkFdLpErFFOM3zElojESoRmBjE8veXaZmR686La/y+3NPAYw7
 5YqAeNNafnvIAOHhq3b4xALx+5AMd3qO9jrOxKYjOeZSddd6/C9NdMl6C A==;
X-CSE-ConnectionGUID: 5YN2BeU4SwWiLB+z7xorYg==
X-CSE-MsgGUID: WslXSClaRfuxdjodEnNDmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="641665"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="641665"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:58:10 -0800
X-CSE-ConnectionGUID: 1blvCUjvQDeGIC6W2Baqnw==
X-CSE-MsgGUID: VOQEwh5oRPmBuauA8gZEjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16832631"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 00:58:11 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:58:10 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 00:58:10 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.56) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 00:58:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FsF3aThD6qknByuFsaiRybPKw5BKP70C+B55PBiUwG9HCfNvD5kG1MhhrpMejvR/vzxJfMiLa719vkaM/K9odoM5zRC3MOAdiAZPyW04V3SD2GeyiroNFJAds1+6fA4IB9StGtRjQffpi6XvsrVWWfH45Unzn/r8ODMAOjz/EURVxTPwrdBL3WGvfy/QOy/XYmaldgLtD91/b04nseuez8iJX48uradsjKCnXetrC7d2MNbby7wvWYN59V0l9h2KcwUb//zDMBax80y7WCBCECm6IRFiQo4plkEe7EL2K9YuSPccTSWe/L63b9ddoOJ0KX9cSJUOcZz31paH6kSOKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pvx7dRvt9L7OKubXlBNDUePqMJ9Jt5hHLv+J7ODZFoE=;
 b=ny0VVZb+iC5UxKF0vk67eczFrI65wsi32+hy5bFzYwOwkj4upbcDO/dcW9g8K1RCBPCbZDrD9WSRbhF/qA/CneEb4bc0I1Hb7BweX8P1NaoyIxXX6EjjLZR9aRrDRLT13vbZXp5Rx9lSygUNDZhcUp1zgVYhC6qgCUquJZ7hxBhdBe65gKoJFc5aOjKLewCxIZN2g1nIZBlNCngaAup7UN4qPp91ETTopsDDK2ZSjdlgh6F0PZ6B3UQkBcqPExqDZXOHs9RLDgz60dMJeDsDD3w4iXfrkgS0gKI4ofq+UGjhbJXV5r6pHROEoA86tPmuBA3bc/cQQ5UZqEKR9C7BCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by CY8PR11MB7394.namprd11.prod.outlook.com
 (2603:10b6:930:85::7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 08:58:02 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 08:58:02 +0000
Date: Tue, 15 Dec 2026 08:57:52 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 08/12] tools/gputop/xe_gputop: query engines
 without xe_query
Message-ID: <chjbtlxbmhnpnfgmdgpnpsjayfxj7bbfgqgxg4fnd3ynwugair@6pfp3ih7hseo>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <514e2bb29f34cc289113f9d27895cc67981ed302.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <514e2bb29f34cc289113f9d27895cc67981ed302.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DUZPR01CA0153.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4bd::6) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|CY8PR11MB7394:EE_
X-MS-Office365-Filtering-Correlation-Id: e5feb917-84a9-48ee-691d-08df5a89863c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|56012099006|4143699003|6133799003|22082099003|18002099003|261026121527099003|261026140227099003|261022105027099003|261022113327099003|261021121427099003|261028144727099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: PoFDHGngyUTPzoHMFXfDwS37Isgplrk/0e0FShPujlAiP5stcdpl5KJSmiy2S6tJ7TqLiiLDqAVVtjS+nXyMkktOju6gksAI3qwhrKceTLRgfze401g0VC3+HYe84AcmNOB539HkIAk8c9k1UNgjOjK9rGsdsyEY+5CbSu1SsAdrqkzO3pC0TPn+ZhkRwkkcPO5ni+BVp/R7bdJEpyAqHcTJLZXlGr1k1c4uxg50ZNGLmf7NXGCtQGywYVYBqbCBO4xiZxQjjOYSF0gWbpM37c9GNQ1+FBmqiah09ReoelNGJ9BcCbbcVjUP7qaPTH1LRon9dhcEKQzdGHU8J6yeeTHy5EYSRRsg0DCyLqVnRv/Lidxxx/wNidhVCfhoEaX9TWNziPROxfIf250YMLLqDM38rVYGsZpBDdLL408osx/lZABe7joAWXD/Cct+qWM2jEOYRmSRZr6PP7+8U4VcYM8/NC1pkiDfp0oqSVDEkRaz/R6z/l6Le+ZcKPlBw3ZjFgWJASvGrrAbYByhK2RBRbLpGRWp0NIRy6CoBMZUw+yElkDYzbXE6WnKF4LqjeVktUozdA180MPVr7DvO2yrT+T9+W5PIlmY9xim3MKse2NEF1a3AMT+cAMdhL4rDg4YA9FGYKbLZ44YbM31nt0nRdN7mUxCumXGIRycVjJGvlY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261028144727099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TnFCeTlKQ1NHNWFraFk2alN4bTVmM2IxOEdHZ1VOSTFjWlNWUmZVNU90QlQy?=
 =?utf-8?B?dDlsNjhvYjlPTW9YcGorVm0vU1BTeVd3MkJjaFJQWk1odVNscmlwYU9scTN3?=
 =?utf-8?B?ZEptb25ETVBEL20wZXlNekdteURBZmsxTFpqWk43SFlmL1o5dndhbVdGYW5K?=
 =?utf-8?B?U0k0dmFXUU1BeUJ5OWhTcUFGYjFJSm90SUtONmtidTU4cXJGTjVCTU1YdVNE?=
 =?utf-8?B?dmI4NVlOM3pvaGN4K2hqTVFLSVNmcXhiYXR6a0JaUmwxdkhmWGVjdWFidFgz?=
 =?utf-8?B?VVBLSER5Qk1vVjZFcDBRRjZVUW5UZThQeXFvQnE5VGFveEpvVjU1cnR3M0Y2?=
 =?utf-8?B?R0EzZmp6OStNOUJIdGduUmJlQ1VyS2dQbDB2dFFEb3F3ZU5xbW5oNEVHQytp?=
 =?utf-8?B?d25uNUJ1ckJydi9pNjFtTlhramczb0lJSjY4YUxoeTY1U05DcVNjdGZzNk1q?=
 =?utf-8?B?QUozVDlWdHA4TGt6K2FSaEtwdFZnQmU4Rmg5VW1hR0l1VlpRa0dIUy91R1lW?=
 =?utf-8?B?SE01S0xTU24zSWVLbjVTT2JXdnBaeDRDalZSUFVwTFNxN2piSERyTDdrRWRD?=
 =?utf-8?B?bTdlcWNOaEh3eC9vM0J1WFhsbEo5TEd6VEF6YmEwZjg0UUVFK2VSRTRzNm5B?=
 =?utf-8?B?WnZobVI1dkp2YTFTUXBnMnowNDN3Ymw5ZWlqaWZ6Slc2NXBsWVpFL0UwS1By?=
 =?utf-8?B?d3RvZ2NBSUZ6V2dSYWtFVVZqc09Sd1Bobmp2elVNRk9GZk1UNkt6dW9MbHNW?=
 =?utf-8?B?Z1l2Zy80bjhsT3VRbzlDT0RsMzhhOFdKbjl2SXU5UE5ndHJRY3pTblg4OXg0?=
 =?utf-8?B?bUs1ZFVNMFlNTjkvRHQzcExQQU1sRGI4M1FpdkpZbzlkTkVVYUd4T3YwN0gz?=
 =?utf-8?B?TzdFL2RsNkNlbG1IYzF1aHJNays3K2N2dnRzSkRIK3FWSVJQRTJLc09mVVpj?=
 =?utf-8?B?NmZQcHFYMy8wS3N6L3RSOXdSWW9CNWMvNkJ5OXo0Y3VISklWWm1ERUVMc2pm?=
 =?utf-8?B?bFZGWVRSaWNkU0cwQjdSMGdWRzJ4MDR3cFlvRlA5czA0M1lhT2RHWXhIOVo2?=
 =?utf-8?B?WFkzOWFabEwxbUlQUzlCY0hsaGMzSXByT0p5K1orSWhoR0dxc2Z3YjMyUHR3?=
 =?utf-8?B?UlVRVklqdEVjdEozK3ZIeFlVRXpEd2xCZTMzRkNNU1VHZFJEaEVmZXRIQmFy?=
 =?utf-8?B?eXJKS1pUaUxxckNUR0Fnd1Y0ZkIrWTAwMkJERkNDQ2YwNWlPL2dzOElTY0JS?=
 =?utf-8?B?QnJiQW02a25pcm5IRWlWV0pOYjNvSFNIV2paZWFaRzQzN1RaNUFtZGU2K1VK?=
 =?utf-8?B?amhJbko4RWVvYTJhVDZ4ell1VUd4THZqMjZEc2VSMDdaSUhHSzdPUWtyQ2Fk?=
 =?utf-8?B?QzhueTRGWElXZ25CUkVTeDVXdXdLTmFoMXpWQjQ5NU5UTFlCT2ZHUDlzMVJ6?=
 =?utf-8?B?U1JOMFVlamE2OFVzSDhLRm9WT2xKbjdHYXBKWjNLaDgyUGM2OVI4NlhXWnBV?=
 =?utf-8?B?ZUNib1pTN05UZEh6MFhxMVRDeHp5YVJNOE9FL1N5ZnJEeVY4SUlXOCtjejRU?=
 =?utf-8?B?UnhmVTFIaHRZVDlVYkpkL2k0NUFZZ3Z3NnovYjF2bkdXNXhlVG9LcnpwVFd1?=
 =?utf-8?B?RnJhdE5iMDJtTjU3a1k2UlpvTnZLd0U2SHhvdCs4aWFsR1dyNHhBVE1Ca1pJ?=
 =?utf-8?B?dE1wQjFtTVlDak0wQy9ZOHlOaU5rdjlWS1JVYTRJaTM2Y1ZHKzV5eHlPTWs4?=
 =?utf-8?B?aDV2enFQeGpxZ1h2N3dSUXQyQkNqTS83U3NFRWpYNmNBb3BKVEdvdUgvNGZN?=
 =?utf-8?B?Zmh0VU9sVDdKSTZEdGR0aTJ6Mk85bXZzS0VvQlhoRnIvcG1ZbVR4c3c1V2Zo?=
 =?utf-8?B?aXMzamt3dDg3bHFnN0JnVG1jY3NSb1pIY0U3d0NhM21BUFp0VFRaMTZLU2pr?=
 =?utf-8?B?MDdMd0RwOXBGU1ZoYnJQNGlOVWdnazNjemFjaG1hRHJNazF0d0JEb0xTek9X?=
 =?utf-8?B?NkFwR281L2I5bXN4ZTRYUlhPbjFjbHNrK1g5ZjB3V0pBL0cvaFRnNitLZExn?=
 =?utf-8?B?VXFiaU9GaEM0bkZkMTZ5QXVCd1pnSC9Xb253a3JRblJHakxONFBqQlA0QWJV?=
 =?utf-8?B?cFBDakZFTTFMeEd3b0RnUWducVJlK3l0SmQ5NlNIdWVHcGxIdnBoWXdRRWdB?=
 =?utf-8?B?U0REaWFwK0hjSi93MDlBdisxL3VUOGZwaXdRQlhwY0FROEdmZEtVdzhvWHpR?=
 =?utf-8?B?bGMwakVUbGJZQi84VTFNbHZaeUxFanA1R001S2ZyQVd6OHJlU0FBcDVHYjhi?=
 =?utf-8?B?aUpsNGRUcVNZVXZHLzRkMFpHMzV0UzRGZnYrcnFSc2F6cG8xbHVGMVBtN241?=
 =?utf-8?Q?dS7oKnux7eWfanaI=3D?=
X-Exchange-RoutingPolicyChecked: FVE/paLATPfEDJb166qHocmXhb15YoLbR6uF4G23JR0CBbVutAgoecG0R24E38W0snoIsn8Hb4ZJ4PU+i9rHymVi4e3vzK3lcegfvjpPEenziw4g2/ASWEEkHC5Sq6hGdSVTd4L6lFbyOlYTzcDjLDiO8GpsUr1g+nbU56+78qdyndjMO2icFfHi67QHzp4YSMdX0aO2kwm02r7ODGTaCEVaQ5naf5w5uTVi4A+mUNKW8sSx7q8Am9FiR8zjvUxN17rnEU7XSv7YePFuGnDACaA25kPqUjgHdJDvK9Pr1v0upwBRng5DRd3pyHplkhP+jOf5t5z9jbyRmm9xm2c6jw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e5feb917-84a9-48ee-691d-08df5a89863c
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 08:58:01.9692 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L+I6yI+oiSWZj3pV6Nnu3CCWB4chhwlTw8JfbZ6bR9hAYJmdlH1nX497JCMTw/E1p8zVrk9etsGkOIZtCeVyFWmUuKqLxuV8Sm3JLzThi7w=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7394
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-08 at 14:08:32 +0100, Sebastian Brzezinka wrote:
> xe_populate_engines() only used the xe_query cache (xe_device_get(),
> xe_number_engines() and xe_for_each_engine()) to list the engines of
> the device. That code lives in lib_igt, a shared library that drags in
> cairo, X11, kmod, libdrm_nouveau and libdrm_amdgpu among others, none
> of which gputop otherwise needs.
> 
> Issue DRM_XE_DEVICE_QUERY_ENGINES directly instead, using the usual
> two step size/data query, and walk the returned array. The engine list
> is the same one xe_query would have provided.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tools/gputop/xe_gputop.c | 65 +++++++++++++++++++++++++++++++++-------
>  tools/gputop/xe_gputop.h |  2 +-
>  2 files changed, 55 insertions(+), 12 deletions(-)
> 
> diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
> index f0d729311..fdd83f778 100644
> --- a/tools/gputop/xe_gputop.c
> +++ b/tools/gputop/xe_gputop.c
> @@ -3,6 +3,11 @@
>   * Copyright © 2025 Intel Corporation
>   */
>  
> +#include <errno.h>
> +#include <string.h>
> +#include <unistd.h>
> +#include <xf86drm.h>
> +
>  #include "xe_gputop.h"
>  
>  #define engine_ptr(pmu_device, n) (&(pmu_device)->engine[(n)])
> @@ -77,16 +82,51 @@ static int engine_cmp(const void *__a, const void *__b)
>  					b->drm_xe_engine.engine_instance);
>  }
>  
> +/*
> + * Query the engines of the device. Returns a malloc'ed reply that the caller
> + * must free, or NULL with errno set.
> + */
> +static struct drm_xe_query_engines *query_engines(int fd)
> +{
> +	struct drm_xe_device_query query = {
> +		.query = DRM_XE_DEVICE_QUERY_ENGINES,
> +	};
> +	struct drm_xe_query_engines *qe;
> +
> +	if (drmIoctl(fd, DRM_IOCTL_XE_DEVICE_QUERY, &query))
> +		return NULL;
> +
> +	if (!query.size) {
> +		errno = ENODEV;
> +		return NULL;
> +	}
> +
> +	qe = calloc(1, query.size);
> +	if (!qe)
> +		return NULL;
> +
> +	query.data = (uintptr_t)qe;
> +	if (drmIoctl(fd, DRM_IOCTL_XE_DEVICE_QUERY, &query)) {
> +		int err = errno;
> +
> +		free(qe);
> +		errno = err;
> +		return NULL;
> +	}
> +
> +	return qe;
> +}
> +
>  void *xe_populate_engines(const void *obj, int index)
>  {
>  	struct xe_gputop *ptr = ((struct xe_gputop *)obj) + index;
>  	struct igt_device_card *card = ptr->card;
>  	uint64_t engine_active_config, engine_total_config;
>  	uint64_t engine_class, engine_instance, gt_shift;
> -	struct drm_xe_engine_class_instance *hwe;
> +	struct drm_xe_query_engines *qe = NULL;
>  	struct xe_pmu_device *engines = NULL;
>  	char device[30];
> -	unsigned int i;
> +	unsigned int i, n;
>  	int ret = 0;
>  	int card_fd;
>  
> @@ -106,18 +146,19 @@ void *xe_populate_engines(const void *obj, int index)
>  	if (card_fd < 0)
>  		return NULL;
>  
> -	xe_device_get(card_fd);
> -	engines = malloc(sizeof(struct xe_pmu_device) +
> -			 xe_number_engines(card_fd) * sizeof(struct xe_engine));
> +	qe = query_engines(card_fd);
> +	if (!qe) {
> +		ret = errno;
> +		goto out;
> +	}
> +
> +	engines = calloc(1, sizeof(struct xe_pmu_device) +
> +			 qe->num_engines * sizeof(struct xe_engine));
>  	if (!engines) {
>  		ret = ENOMEM;
>  		goto out;
>  	}
>  
> -	memset(engines, 0, sizeof(struct xe_pmu_device) +
> -	       xe_number_engines(card_fd) * sizeof(struct xe_engine));
> -
> -	engines->num_engines = 0;
>  	gt_shift = pmu_format_shift(card_fd, "gt");
>  	engine_class = pmu_format_shift(card_fd, "engine_class");
>  	engine_instance = pmu_format_shift(card_fd, "engine_instance");
> @@ -140,7 +181,9 @@ void *xe_populate_engines(const void *obj, int index)
>  		goto out;
>  	}
>  
> -	xe_for_each_engine(card_fd, hwe) {
> +	for (n = 0; n < qe->num_engines; n++) {
> +		const struct drm_xe_engine_class_instance *hwe =
> +			&qe->engines[n].instance;
>  		uint64_t  param_config;
>  		struct xe_engine *engine;
>  
> @@ -182,7 +225,7 @@ void *xe_populate_engines(const void *obj, int index)
>  	}
>  
>  out:
> -	xe_device_put(card_fd);
> +	free(qe);
>  	close(card_fd);
>  
>  	if (ret) {
> diff --git a/tools/gputop/xe_gputop.h b/tools/gputop/xe_gputop.h
> index c29412afc..3e8a41b26 100644
> --- a/tools/gputop/xe_gputop.h
> +++ b/tools/gputop/xe_gputop.h
> @@ -8,11 +8,11 @@
>  
>  #include <dirent.h>
>  
> +#include "drm-uapi/xe_drm.h"
>  #include "igt_device_scan.h"
>  #include "igt_gputop.h"
>  #include "igt_perf.h"
>  #include "utils.h"
> -#include "xe/xe_query.h"
>  
>  struct xe_engine {
>  	const char *name;
> -- 
> 2.56.1
> 

Looks sane:
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

-- 
Best Regards,
Krzysztof
