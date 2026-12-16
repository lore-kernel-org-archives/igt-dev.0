Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E21A606A337
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 09:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fKBwBV6o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BEB2310E2DB;
	Wed, 16 Dec 2026 09:32:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FF1010E77E
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 09:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797413481; x=1828949481;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=hy6DyWcHJx8W4Rl0vwjwufXZ0kNZU9J21c1scyGRQpk=;
 b=fKBwBV6o+9MpCpmQPiOVS366J5JhHJ2ZAKwRKIeRLSu1gLFkAiu31b8m
 UEPRq7L8ZufQHs2eTjL7iGg71gveNIhTN5gCEMLBnsogqNt6ONxq1h9uh
 YGzqSmvWDQs9yRWZ1FMLV9GNvRw/VrUMxDToUuP+tJYQF8IfA4fMWzT4f
 MIPeTAsZcbK49y1NMIHIZq4nt48xwlJ69YShXLLYjp4iCJ4/nJ4TSndds
 VXTwZKA/11199hZSTZsLx7l3i5TbyiYI0QRkjvp1wfJ4rg/dvSILwvOYK
 EFu5rohRCumAercwd4b82plCdj6SxqFvTyBgUKvxS9fp2Nmtg4ZhJ3wyI g==;
X-CSE-ConnectionGUID: /g27VPRIT5uDnCrc0251+w==
X-CSE-MsgGUID: cl5yfvd1SBu6LkXZqnz5Ng==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6372713"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6372713"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:31:20 -0800
X-CSE-ConnectionGUID: hwej29loT/CHP0wJJLU6jA==
X-CSE-MsgGUID: 6YIhWPAyREGtqDOYh/r+AA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17141515"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 01:31:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:31:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 01:31:18 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 01:31:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PHb6ehkSKRInigCFa2CVzNFSVPpmg+D8pkdhKjDDoKL3B6K8ucbs4F9jTEIO0iRw6LtgmOg+YdF3frNIm4Ylp7upce5vxGBL+wRjBp+Uw3VZgZIISA3VCe4UPMzLXHbjLrQsZjzlUNyXqjWArUswmQmmOb3a6zyUtt0HXvwqtLrKzntpp0kEqc7SBdIcOIaHCRMkOt79eKbbd6RJNry2TAkeCujhmrtnPSeGjYc1lthtWGrcYOxGliqmjzw37VPMSG5CtF8qRyTC/bSVASvr/qciGziTO4Ydf3u0evehy8SmHAg5pXmYG9+il4kKECP2aXWt2GF09HFR2d02mlejkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hy6DyWcHJx8W4Rl0vwjwufXZ0kNZU9J21c1scyGRQpk=;
 b=mm6VYUpmfv3wFUn+UAzkkDcVFKOuvjb59+WIXcaVvLHnoK3oq9cxAj0m7AvbGqzEeAa4mFgrZJJKT7wQBkl6SJ/ftAYCDZxPV3Mv4ZhH7a/vlBozme37fEe+cNG1xxGrxs6m6mbxPcWZkfEahwGfrDXNjTsf7WpklQQ+V6ufbdoyBsCwXT/iBJDweHM9rFcw8u8FSa5PyyobHbNWYVikWImLSdV591LycNmhpXLnyGadvDx7FacHyv0FqzUUwfLVSdZcKX040l8WaChANopvJN2HKZH12tTBU7/mxNwMzVDRsNhpkcG/PGa23y9h6lPysXATXLQez3p3WE6ukmHHiQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by PH0PR11MB9612.namprd11.prod.outlook.com
 (2603:10b6:510:3b0::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 09:31:09 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Wed, 16 Dec 2026
 09:31:09 +0000
Date: Wed, 16 Dec 2026 09:30:59 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v3 2/4] lib: Include igt_macros.h where
 ARRAY_SIZE() is used
Message-ID: <5xxhxreyg72iaj442vm225hlwfcvhvb4v4rwp5lib6pasnt5mv@wh3ehpfawquo>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
 <2bba2898fe7e01d9118d800dc6ee2206adfeb976.1797328495.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <2bba2898fe7e01d9118d800dc6ee2206adfeb976.1797328495.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: VI1PR09CA0125.eurprd09.prod.outlook.com
 (2603:10a6:803:78::48) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|PH0PR11MB9612:EE_
X-MS-Office365-Filtering-Correlation-Id: f200979f-f553-4c76-fd2c-08df5b5750fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|56012099006|11063799006|4143699003|6133799003|3023799007|18002099003|22082099003|261026121527099003|261026140227099003|261022113327099003|261021121427099003|261021135927099003|261022115727099003|261022105027099003|261021123027099003|261028144727099003|261022075727099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: TtIveH0naOtEgrNFu/np0+lqXhK+9doLSQs4EiHbCIoGATZrLT44088SEtw/UoAEybnbBbBX1cLzkm7xooEywx9HX/fimSnc4ZQSuv2EOTeZThH/JTP1ItruQOyFIK1RWCukfdX80YMmmTUNwdH6lJmHLRQ6vEuoWwLagSOG+NRnt7sS3NsK7hX6gzVKcQMHsxHdXIDggnLhKUQLiPvCxzev+w7i/ODaFfdZC/Ih00ZO/vwgqA24rFY7vusEO90w8nu0FLQnc+/RrtXRLWc/Y6ditg6KaUDfUvnZ3kelEzWigXvgSFOBW3KoRIuE5KiOgyki0JFMP2w3AWdKTBMX0PcGSCD3OzzHgzLyMSHdwSb9k86+Wy747Zr/e9q92CrsnpW4Nb3NWZXQ7vgSwfrOOHCZ6RHsQY7NZGlBUx5+1S+ikZaqsD7r5PfarjVxUPLkc0oW5SuRcb6P++FbJVx9DhREXNDjfB4WpXElgyhhmn4yXBVxxwjVuIDLD318mgBczbOWfEfVzM303d6IyP5JCXWbWjJQo2Ia52y4+PWv2m/kIlRTVjROtVCLnDnJY12IKi0JhbU9cgRC0sLoPOVOA97TnZ/H8/PIVrt7zjjCKJ8eVdM+eX9tBclKqlWuwwSlPLsFPSEnHzY/gM2JY1nwpDWsKjxVAEyYYKw4Ux1sNcE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(56012099006)(11063799006)(4143699003)(6133799003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261022113327099003)(261021121427099003)(261021135927099003)(261022115727099003)(261022105027099003)(261021123027099003)(261028144727099003)(261022075727099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OXhrYis3eDZmZ2FGV0dKU3pJZG9zV1ExbUFGWDRuTU0rRGJvQjR2UTlENWxs?=
 =?utf-8?B?K1RjcCt3dTVXYWRKa2h5TG9HNU5tSXNsRTRXQlI0ZlduaXFNempQZm5RYU85?=
 =?utf-8?B?QWJaQWVUamhZYmpNVWdGYVU1UU16N09aTGUzc3FpaHpvUWhFdWVVeGpFM08y?=
 =?utf-8?B?UCtmRTA2N1R4djB2TXJLRFpPWDFERXRvV29Pb2cxVmdDYm90ZGs2VExzbWZQ?=
 =?utf-8?B?TFhHY2d6dDRNakJDaU85NUZtSldHU3hGWDJ5bm8xM0luYkMwWDdzSXphaTBF?=
 =?utf-8?B?ZVdCZDF1V3o3ZzlDWU9WNUhiVGJldmRTYVFkVDRwUGp3UXEzb1IveVUyQk8x?=
 =?utf-8?B?MC9GRkdneFFmZGRBbHZNNWhnM2RvT2NyRjRVOU11djVYTkJ2S2NmWWNzaE5h?=
 =?utf-8?B?KzNhcE5rckN6WG9aYWI4dW8vOGR0VjZGOXlMZ29UaWpTM053ZTdocGErMUV0?=
 =?utf-8?B?V01SSk5mMEFicHhKdENUenFwWjJ6RDh5V2RiVDdLYlFndFNxYko0N2VlWTJB?=
 =?utf-8?B?UExML3dKU1Y2TnExZUgzWTFWbHhtOWUwRzJaRDZQZHdxRms4QXVTa1o3a0xw?=
 =?utf-8?B?VFdMdHhiMXZwR3NTUFhJNFpMcGk2ejhzcVJqM0pXNU43VXFNRFpMc2prWS8v?=
 =?utf-8?B?MXZhQkEzT1hyNnoySlQzUTc0c1VRY1hnMmk4SDVQbmh4Rk16Uml2YllVN2Mv?=
 =?utf-8?B?Sm1PWE9PUW45RDVKQXJpakJUSUJMcEg0TVFBY1ZlMEx0d1JsSTZPQzAzV29B?=
 =?utf-8?B?QWtLWEVNdng2Y2Y1SGdrdFY2T1lFeUZqMFpsWG0xWkQ2cWFaTzFMWjNFbEJ1?=
 =?utf-8?B?WG94R3hsUGJkNXJmanFEMjBCd2Z4bHBpL2lObWZzRnA0YXc1L0cvTlQxYWR2?=
 =?utf-8?B?WGVKaU1ZN3NOU3NSOHR2ZEYvZXVxMjNmY0xZemFLOU9HelUvRVJGSlBWUFRh?=
 =?utf-8?B?QktTU21PekNTTnI5d1g3cXZtU3ROWFJ6U2JyS1hZeXRXQlNDSnQvc3RsaW1L?=
 =?utf-8?B?Q2EyeDdyMTlzV1FmNS9yTTBYQ2V1M1ovRFVXTTRMeTZVSjRaQ1EvU0tRb2dW?=
 =?utf-8?B?RnhVZXhGRFpCcUxXcUZiKzZZblNUalFYaGtydXp5QXg3dDJRTVdvL2dwS3NK?=
 =?utf-8?B?OUx5TXBObHNUNFhjNHkvaTJ2VUdXRFdPWFJjbUJEaWUzMHpKM2N4QzEzN1F3?=
 =?utf-8?B?cElIaUpyWFFwenJ3dGthSFJYcnhuc29sTFo5MXFuenk4ZEZLaERlQVgwT0JR?=
 =?utf-8?B?bTYwK05CYzVTYWsvQjIrTXAzVjVRTWtKMC85LzBxMDRmeStFbGl0N3FBandE?=
 =?utf-8?B?S2ZSZ3BkVEZlU0ZNZUhzYktSd3ZaMzdhZ3pmNUVVWi9sK05BamNvZW5jeElG?=
 =?utf-8?B?aEJnaVd2M0xjRU9rM0t4c1NJRG9KeWtQT2Y2dDhhS3J1UFphUi9zSjdTaWJR?=
 =?utf-8?B?c2ZOZzZnd1c3K2dtb1Vtc3VEWGF6V0dlOWN1TVlXRmllU0FBMHRWMFpqMldk?=
 =?utf-8?B?OWcvK2JPQnhXSzhNWTdaMThuNWhqNkJJbXFDaVo0cWEzNkVFM0lFbUxBbGtu?=
 =?utf-8?B?V3hOVG4yWENFY1phUDZEWnVSaUJIdHdPUGtVUzlHTU9sK0paazNjWGg0RGdE?=
 =?utf-8?B?bFYwMkdiazh0TUIvUStSQVBtajhRbVZQbTRrcythUkhlTDBaK3pKaUovZzVG?=
 =?utf-8?B?b0l6cnQ4SnUxVnUrTmZlaW1EK2F3WENwY2E0RjdKTzN0VDlYem53cU94VDRi?=
 =?utf-8?B?eFdaK1I4TnVDTWs1bkxOWGZYZkhReHRUeVh5WDBWNHhFY2piRDRZczRUR09B?=
 =?utf-8?B?UlhuQm5oM0lUT1JNek5HNmhaUVlSV3NPb2UxeUxLaGZPd0d1a1Y3ZzlxZXBS?=
 =?utf-8?B?WHEyQk5CYzFsaXQxcnhoaW1TUTVQT0l0UWVHZnRKZWgwUThia0tMT1k2bTAy?=
 =?utf-8?B?TmMrVGZlRzRrcFEzR2R4UVN6RkVML1NWNHNVWXNTM05QM09lUmpxS2VObUdN?=
 =?utf-8?B?R2xxOGlUa1lxMzZnSDUyOUtvSFdiL05Td2JSNjdVaXg3MFRRb3JiK3llM2JX?=
 =?utf-8?B?S2pxRzYzV2dHMEhoYS9TbXV0RnFLQnpwSVhZZnNjSVBMNzVZQ0RRVitBUWhy?=
 =?utf-8?B?VENKd2F1dmdzcmFmQ0p6VkJVLzdWSkZsOHI2Qm1NU0ZLL0ZyR05ONldob0VY?=
 =?utf-8?B?UnkrTW0yclBlcEUvUHJOL2JhRXFnK3Y1UTc2OGlKYis0aDlFWWVhRUh5eDdo?=
 =?utf-8?B?b0dvOUNlZ2FDNnpqVEZxL3Qrc2xHYVlVenlkQU1lK2pITGFZRnR2L2dzWk1X?=
 =?utf-8?B?bGxFRDJmVHRGNlp2OGcrdk9ZU0J1S0t6R3NPN3hqaFowVWlGbjk1N1ltTWta?=
 =?utf-8?Q?LFC3c+G1rvQTW23Y=3D?=
X-Exchange-RoutingPolicyChecked: JYnyNlSflNBM0Yt/nO2IS3l9cbsNDZ2w4mZQ2E2bAQXKPOWnVNugmSbaY6tRe9Y81bRW0z7yt8UUpJLnYTqiv3EWkH7WF0Wt8NSKggzMv8WDQ1PCVu0E2ch/DCRTMzlaxeaEqpaAEdvS2cd/s+2GDb/c//bZd5VJbOkkNQxCXwdytoukSbOAmFpZ4rZhw0atAB4aCmynk2sST88HDtQrsJ9v0YK83C6JBF58I6Uvh1OWUUx8erkqzyoaywdu5mlvieHhSVmTHtUueoyajNBcTIWq6N4KjJdEAYu7QH9ZOpLKGJmS+KYm3gFIQpc9d3tSvNbc48UwRDPnIBrsPeZynA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f200979f-f553-4c76-fd2c-08df5b5750fa
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 09:31:09.2557 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DgHTOxpuCqgRG6PUxpiA5DhXqfX33ZcBsHI1qLlO//R8DRfOCXbmkJA9FRyDMA9Li8b+LoGnGUEJa/LW3HaG6fqcRP4EYBHHIEccbb0/aRc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB9612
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

Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>

On 2026-12-15 at 11:12:54 +0100, Sebastian Brzezinka wrote:
> drmtest.h included igt_macros.h only so that existing users of
> ARRAY_SIZE() kept working. drmtest.h itself does not use the macro,
> so having it pull in the header is an unnecessary dependency.
> 
> Add an explicit #include "igt_macros.h" to every file that uses
> ARRAY_SIZE() and drop the include from drmtest.h
> 
> lib/tests/igt_describe.c compares the --describe output, which
> contains the __LINE__ of every subtest, against hardcoded line
> numbers. Adding the include shifts those lines by one, so update the
> expected values accordingly.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  benchmarks/gem_wsim.c                         |  1 +
>  benchmarks/xe_exec_ctx.c                      |  1 +
>  lib/amdgpu/amd_command_submission.c           |  1 +
>  lib/amdgpu/amd_spm.c                          |  1 +
>  .../compute_utils/amd_dispatch_helpers.c      |  1 +
>  lib/drmtest.c                                 |  1 +
>  lib/drmtest.h                                 |  1 -
>  lib/gpgpu_shader.c                            |  1 +
>  lib/gpgpu_shader.h                            |  2 ++
>  lib/i915/gem_engine_topology.c                |  1 +
>  lib/i915/intel_fbc.c                          |  1 +
>  lib/i915/intel_memory_region.c                |  1 +
>  lib/i915/intel_memory_region.h                |  1 +
>  lib/igt_amd.c                                 |  1 +
>  lib/igt_aux.c                                 |  1 +
>  lib/igt_color.c                               |  1 +
>  lib/igt_color_encoding.c                      |  1 +
>  lib/igt_core.c                                |  1 +
>  lib/igt_device_scan.c                         |  1 +
>  lib/igt_drm_fdinfo.c                          |  1 +
>  lib/igt_dummyload.c                           |  1 +
>  lib/igt_fb.c                                  |  1 +
>  lib/igt_kms.c                                 |  1 +
>  lib/igt_msm.c                                 |  1 +
>  lib/igt_pm.c                                  |  1 +
>  lib/igt_power.c                               |  1 +
>  lib/igt_store.c                               |  1 +
>  lib/igt_vmwgfx.c                              |  1 +
>  lib/igt_vrr.c                                 |  1 +
>  lib/imagination/pvr_device_info.c             |  1 +
>  lib/intel_aux_pgtable.c                       |  1 +
>  lib/intel_batchbuffer.c                       |  1 +
>  lib/intel_bufops.c                            |  1 +
>  lib/intel_compute.c                           |  1 +
>  lib/monitor_edids/dp_edids.h                  |  1 +
>  lib/monitor_edids/hdmi_edids.h                |  1 +
>  lib/monitor_edids/monitor_edids_helper.c      |  1 +
>  lib/tests/igt_abort.c                         |  1 +
>  lib/tests/igt_assert.c                        |  1 +
>  lib/tests/igt_conflicting_args.c              |  1 +
>  lib/tests/igt_describe.c                      | 21 ++++++++++---------
>  lib/tests/igt_dynamic_subtests.c              |  1 +
>  lib/tests/igt_exit_handler.c                  |  1 +
>  lib/tests/igt_fork.c                          |  1 +
>  lib/tests/igt_invalid_subtest_name.c          |  1 +
>  lib/tests/igt_kms_array_diff.c                |  1 +
>  lib/tests/igt_list_only.c                     |  1 +
>  lib/tests/igt_nesting.c                       |  1 +
>  lib/tests/igt_no_exit.c                       |  1 +
>  lib/tests/igt_no_subtest.c                    |  1 +
>  lib/tests/igt_segfault.c                      |  1 +
>  lib/tests/igt_sysfs_choice.c                  |  1 +
>  lib/tests/igt_thread.c                        |  1 +
>  lib/xe/xe_legacy.c                            |  1 +
>  lib/xe/xe_oa.c                                |  1 +
>  lib/xe/xe_query.c                             |  1 +
>  lib/xe/xe_spin.c                              |  1 +
>  lib/xe/xe_sriov_provisioning.c                |  1 +
>  lib/xe/xe_util.h                              |  1 +
>  runner/runner_json_tests.c                    |  1 +
>  runner/runner_tests.c                         |  1 +
>  tests/amdgpu/amd_color.c                      |  1 +
>  tests/amdgpu/amd_cursor_overlay.c             |  1 +
>  tests/amdgpu/amd_dispatch.c                   |  1 +
>  tests/amdgpu/amd_dp_dsc.c                     |  1 +
>  tests/amdgpu/amd_fuzzing.c                    |  1 +
>  tests/amdgpu/amd_link_settings.c              |  1 +
>  tests/amdgpu/amd_plane.c                      |  1 +
>  tests/amdgpu/amd_queue_reset.c                |  1 +
>  tests/amdgpu/amd_ras.c                        |  1 +
>  tests/amdgpu/amd_spm.c                        |  1 +
>  tests/amdgpu/amd_vpe.c                        |  1 +
>  tests/chamelium/kms_chamelium_color.c         |  1 +
>  .../chamelium/kms_chamelium_color_pipeline.c  |  1 +
>  tests/chamelium/kms_chamelium_edid.c          |  1 +
>  tests/dmabuf_sync_file.c                      |  1 +
>  tests/drm_virtgpu.c                           |  1 +
>  tests/fbdev.c                                 |  1 +
>  tests/imagination/pvr_dev_query.c             |  1 +
>  tests/imagination/pvr_heap_info.c             |  1 +
>  tests/imagination/pvr_hwrt.c                  |  1 +
>  tests/imagination/pvr_submit_jobs.c           |  1 +
>  tests/imagination/pvr_vm_map.c                |  1 +
>  tests/intel/api_intel_allocator.c             |  1 +
>  tests/intel/api_intel_bb.c                    |  1 +
>  tests/intel/gem_bad_reloc.c                   |  1 +
>  tests/intel/gem_blits.c                       |  1 +
>  tests/intel/gem_close.c                       |  1 +
>  tests/intel/gem_create.c                      |  1 +
>  tests/intel/gem_ctx_create.c                  |  1 +
>  tests/intel/gem_ctx_isolation.c               |  1 +
>  tests/intel/gem_ctx_param.c                   |  1 +
>  tests/intel/gem_ctx_persistence.c             |  1 +
>  tests/intel/gem_ctx_shared.c                  |  1 +
>  tests/intel/gem_ctx_switch.c                  |  1 +
>  tests/intel/gem_eio.c                         |  1 +
>  tests/intel/gem_exec_await.c                  |  1 +
>  tests/intel/gem_exec_balancer.c               |  1 +
>  tests/intel/gem_exec_capture.c                |  1 +
>  tests/intel/gem_exec_endless.c                |  1 +
>  tests/intel/gem_exec_fair.c                   |  1 +
>  tests/intel/gem_exec_fence.c                  |  1 +
>  tests/intel/gem_exec_latency.c                |  1 +
>  tests/intel/gem_exec_nop.c                    |  1 +
>  tests/intel/gem_exec_params.c                 |  1 +
>  tests/intel/gem_exec_reloc.c                  |  1 +
>  tests/intel/gem_exec_schedule.c               |  1 +
>  tests/intel/gem_fenced_exec_thrash.c          |  1 +
>  tests/intel/gem_gtt_hog.c                     |  1 +
>  tests/intel/gem_linear_blits.c                |  1 +
>  tests/intel/gem_mmap.c                        |  1 +
>  tests/intel/gem_mmap_gtt.c                    |  1 +
>  tests/intel/gem_mmap_offset.c                 |  1 +
>  tests/intel/gem_mmap_wc.c                     |  1 +
>  tests/intel/gem_render_copy.c                 |  1 +
>  tests/intel/gem_reset_stats.c                 |  1 +
>  tests/intel/gem_softpin.c                     |  1 +
>  tests/intel/gem_sync.c                        |  1 +
>  tests/intel/gem_tiled_fence_blits.c           |  1 +
>  tests/intel/gem_unfence_active_buffers.c      |  1 +
>  tests/intel/gem_unref_active_buffers.c        |  1 +
>  tests/intel/gem_userptr_blits.c               |  1 +
>  tests/intel/gem_workarounds.c                 |  1 +
>  tests/intel/gen7_exec_parse.c                 |  1 +
>  tests/intel/gen9_exec_parse.c                 |  1 +
>  tests/intel/i915_drm_fdinfo.c                 |  1 +
>  tests/intel/i915_module_load.c                |  1 +
>  tests/intel/i915_pm_rc6_residency.c           |  1 +
>  tests/intel/i915_pm_rpm.c                     |  1 +
>  tests/intel/i915_pm_rps.c                     |  1 +
>  tests/intel/i915_query.c                      |  1 +
>  tests/intel/kms_big_fb.c                      |  1 +
>  tests/intel/kms_busy.c                        |  1 +
>  tests/intel/kms_ccs.c                         |  1 +
>  tests/intel/kms_color_pipeline.c              |  1 +
>  tests/intel/kms_dp_link_training.c            |  1 +
>  tests/intel/kms_draw_crc.c                    |  1 +
>  tests/intel/kms_dsc.c                         |  1 +
>  tests/intel/kms_fbc_dirty_rect.c              |  1 +
>  tests/intel/kms_fence_pin_leak.c              |  1 +
>  tests/intel/kms_flip_scaled_crc.c             |  1 +
>  tests/intel/kms_hdmi_audio_bw.c               |  1 +
>  tests/intel/kms_pm_backlight.c                |  1 +
>  tests/intel/kms_pm_dc.c                       |  1 +
>  tests/intel/kms_pm_rpm.c                      |  1 +
>  tests/intel/kms_psr.c                         |  1 +
>  tests/intel/kms_psr2_sf.c                     |  1 +
>  tests/intel/kms_psr_stress_test.c             |  1 +
>  tests/intel/kms_sharpness_filter.c            |  1 +
>  tests/intel/perf.c                            |  1 +
>  tests/intel/perf_pmu.c                        |  1 +
>  tests/intel/prime_mmap.c                      |  1 +
>  tests/intel/prime_self_import.c               |  1 +
>  tests/intel/sysfs_heartbeat_interval.c        |  1 +
>  tests/intel/sysfs_preempt_timeout.c           |  1 +
>  tests/intel/sysfs_timeslice_duration.c        |  1 +
>  tests/intel/xe_compute.c                      |  1 +
>  tests/intel/xe_configfs.c                     |  1 +
>  tests/intel/xe_copy_basic.c                   |  1 +
>  tests/intel/xe_create.c                       |  1 +
>  tests/intel/xe_debugfs.c                      |  1 +
>  tests/intel/xe_dma_buf_sync.c                 |  1 +
>  tests/intel/xe_drm_fdinfo.c                   |  1 +
>  tests/intel/xe_err_injection.c                |  1 +
>  tests/intel/xe_eu_stall.c                     |  1 +
>  tests/intel/xe_evict.c                        |  1 +
>  tests/intel/xe_exec_atomic.c                  |  1 +
>  tests/intel/xe_exec_balancer.c                |  1 +
>  tests/intel/xe_exec_basic.c                   |  1 +
>  tests/intel/xe_exec_compute_mode.c            |  1 +
>  tests/intel/xe_exec_fault_mode.c              |  1 +
>  tests/intel/xe_exec_mix_modes.c               |  1 +
>  tests/intel/xe_exec_multi_queue.c             |  1 +
>  tests/intel/xe_exec_reset.c                   |  1 +
>  tests/intel/xe_exec_store.c                   |  1 +
>  tests/intel/xe_exec_system_allocator.c        |  1 +
>  tests/intel/xe_exec_threads.c                 |  1 +
>  tests/intel/xe_live_ktest.c                   |  1 +
>  tests/intel/xe_madvise.c                      |  1 +
>  tests/intel/xe_multigpu_svm.c                 |  1 +
>  tests/intel/xe_oa.c                           |  1 +
>  tests/intel/xe_page_reclaim.c                 |  1 +
>  tests/intel/xe_pat.c                          |  1 +
>  tests/intel/xe_peer2peer.c                    |  1 +
>  tests/intel/xe_pm.c                           |  1 +
>  tests/intel/xe_pm_residency.c                 |  1 +
>  tests/intel/xe_pmt.c                          |  1 +
>  tests/intel/xe_pmu.c                          |  1 +
>  tests/intel/xe_prime_self_import.c            |  1 +
>  tests/intel/xe_query.c                        |  1 +
>  tests/intel/xe_ras.c                          |  1 +
>  tests/intel/xe_spin_batch.c                   |  1 +
>  tests/intel/xe_sriov_mmio_regs.c              |  1 +
>  tests/intel/xe_sriov_scheduling.c             |  1 +
>  tests/intel/xe_sysfs_preempt_timeout.c        |  1 +
>  tests/intel/xe_sysfs_timeslice_duration.c     |  1 +
>  tests/intel/xe_tlb.c                          |  1 +
>  tests/intel/xe_vm.c                           |  1 +
>  tests/intel/xe_waitfence.c                    |  1 +
>  tests/intel/xe_wedged.c                       |  1 +
>  tests/kms_addfb_basic.c                       |  1 +
>  tests/kms_atomic.c                            |  1 +
>  tests/kms_atomic_transition.c                 |  1 +
>  tests/kms_bw.c                                |  1 +
>  tests/kms_color.c                             |  1 +
>  tests/kms_color_helper.c                      |  1 +
>  tests/kms_colorop.c                           |  1 +
>  tests/kms_content_protection.c                |  1 +
>  tests/kms_cursor_crc.c                        |  1 +
>  tests/kms_cursor_edge_walk.c                  |  1 +
>  tests/kms_cursor_legacy.c                     |  1 +
>  tests/kms_dither.c                            |  1 +
>  tests/kms_force_connector_basic.c             |  1 +
>  tests/kms_getfb.c                             |  1 +
>  tests/kms_hdr.c                               |  1 +
>  tests/kms_invalid_mode.c                      |  1 +
>  tests/kms_pipe_crc_basic.c                    |  1 +
>  tests/kms_plane.c                             |  1 +
>  tests/kms_plane_alpha_blend.c                 |  1 +
>  tests/kms_plane_cursor.c                      |  1 +
>  tests/kms_plane_lowres.c                      |  1 +
>  tests/kms_plane_multiple.c                    |  1 +
>  tests/kms_plane_scaling.c                     |  1 +
>  tests/kms_prime.c                             |  1 +
>  tests/kms_prop_blob.c                         |  1 +
>  tests/kms_properties.c                        |  1 +
>  tests/kms_rmfb.c                              |  1 +
>  tests/kms_rotation_crc.c                      |  1 +
>  tests/kms_setmode.c                           |  1 +
>  tests/kms_tiled_display.c                     |  1 +
>  tests/kms_universal_plane.c                   |  1 +
>  tests/kms_vrr.c                               |  1 +
>  tests/kms_writeback.c                         |  1 +
>  tests/msm/msm_bo.c                            |  1 +
>  tests/msm/msm_perfcntrs.c                     |  1 +
>  tests/msm/msm_recovery.c                      |  1 +
>  tests/msm/msm_shrink.c                        |  1 +
>  tests/msm/msm_submit.c                        |  1 +
>  tests/msm/msm_submitoverhead.c                |  1 +
>  tests/nouveau_crc.c                           |  1 +
>  tests/panfrost/panfrost_get_param.c           |  1 +
>  tests/prime_vgem.c                            |  1 +
>  tests/syncobj_timeline.c                      |  1 +
>  tests/syncobj_wait.c                          |  1 +
>  tests/unigraf/unigraf_lt.c                    |  1 +
>  tests/v3d/v3d_get_param.c                     |  1 +
>  tests/v3d/v3d_job_submission.c                |  1 +
>  tests/v3d/v3d_perfmon.c                       |  1 +
>  tests/v3d/v3d_submit_cl.c                     |  1 +
>  tests/v3d/v3d_submit_csd.c                    |  1 +
>  tests/vkms/vkms_configfs.c                    |  1 +
>  tests/vmwgfx/vmw_ref_count.c                  |  1 +
>  tools/hsw_compute_wrpll.c                     |  1 +
>  tools/igt_hdmi_compliance.c                   |  1 +
>  tools/igt_power.c                             |  1 +
>  tools/intel_audio_dump.c                      |  1 +
>  tools/intel_display_poller.c                  |  1 +
>  tools/intel_gpu_frequency.c                   |  1 +
>  tools/intel_hdcp.c                            |  1 +
>  tools/intel_infoframes.c                      |  1 +
>  tools/intel_opregion_decode.c                 |  1 +
>  tools/intel_reg.c                             |  1 +
>  tools/intel_reg_decode.c                      |  1 +
>  tools/intel_reg_spec.c                        |  1 +
>  tools/intel_tiling_detect.c                   |  1 +
>  tools/intel_vbt_decode.c                      |  1 +
>  tools/intel_watermark.c                       |  1 +
>  tools/xe-perf/xe_perf_recorder.c              |  1 +
>  268 files changed, 278 insertions(+), 11 deletions(-)
> 
> diff --git a/benchmarks/gem_wsim.c b/benchmarks/gem_wsim.c
> index a538cb404..1417e12e9 100644
> --- a/benchmarks/gem_wsim.c
> +++ b/benchmarks/gem_wsim.c
> @@ -48,6 +48,7 @@
>  #include "drm.h"
>  #include "drmtest.h"
>  #include "igt_device_scan.h"
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "intel_reg.h"
>  #include "ioctl_wrappers.h"
> diff --git a/benchmarks/xe_exec_ctx.c b/benchmarks/xe_exec_ctx.c
> index d08c97402..f09c24962 100644
> --- a/benchmarks/xe_exec_ctx.c
> +++ b/benchmarks/xe_exec_ctx.c
> @@ -4,6 +4,7 @@
>   */
>  
>  #include <stdio.h>
> +#include "igt_macros.h"
>  #include "intel_reg.h"
>  #include "ioctl_wrappers.h"
>  #include "lib/igt_syncobj.h"
> diff --git a/lib/amdgpu/amd_command_submission.c b/lib/amdgpu/amd_command_submission.c
> index aa9b37d87..38be31698 100644
> --- a/lib/amdgpu/amd_command_submission.c
> +++ b/lib/amdgpu/amd_command_submission.c
> @@ -6,6 +6,7 @@
>   */
>  
>  #include <amdgpu.h>
> +#include "igt_macros.h"
>  #include "lib/amdgpu/amd_memory.h"
>  #include "lib/amdgpu/amd_sdma.h"
>  #include "lib/amdgpu/amd_PM4.h"
> diff --git a/lib/amdgpu/amd_spm.c b/lib/amdgpu/amd_spm.c
> index c070decc9..242da92f0 100644
> --- a/lib/amdgpu/amd_spm.c
> +++ b/lib/amdgpu/amd_spm.c
> @@ -11,6 +11,7 @@
>  #include "amd_memory.h"
>  #include "amd_ip_blocks.h"
>  #include "amdgpu_asic_addr.h"
> +#include "igt_macros.h"
>  #include "shaders/amd_llvm_asm.h"
>  
>  #include <errno.h>
> diff --git a/lib/amdgpu/compute_utils/amd_dispatch_helpers.c b/lib/amdgpu/compute_utils/amd_dispatch_helpers.c
> index cbaea3e98..3ba255f9f 100644
> --- a/lib/amdgpu/compute_utils/amd_dispatch_helpers.c
> +++ b/lib/amdgpu/compute_utils/amd_dispatch_helpers.c
> @@ -7,6 +7,7 @@
>  
>  #include "amdgpu/compute_utils/amd_dispatch_helpers.h"
>  #include "amdgpu/amd_memory.h"
> +#include "igt_macros.h"
>  #include <amdgpu_drm.h>
>  #include "amdgpu/amd_PM4.h"
>  #include "amdgpu/amd_ip_blocks.h"
> diff --git a/lib/drmtest.c b/lib/drmtest.c
> index 1e789d2af..9ab700ac4 100644
> --- a/lib/drmtest.c
> +++ b/lib/drmtest.c
> @@ -49,6 +49,7 @@
>  #include "drmtest.h"
>  #include "i915_drm.h"
>  #include "i915/gem.h"
> +#include "igt_macros.h"
>  #include "xe/xe_query.h"
>  #include "intel_chipset.h"
>  #include "intel_io.h"
> diff --git a/lib/drmtest.h b/lib/drmtest.h
> index 6e556df45..9583c4aa3 100644
> --- a/lib/drmtest.h
> +++ b/lib/drmtest.h
> @@ -37,7 +37,6 @@
>  #include <xf86drm.h>
>  
>  #include "igt_core.h"
> -#include "igt_macros.h"
>  
>  int __get_drm_device_name(int fd, char *name, int name_size);
>  
> diff --git a/lib/gpgpu_shader.c b/lib/gpgpu_shader.c
> index e153c362f..3fbf4461e 100644
> --- a/lib/gpgpu_shader.c
> +++ b/lib/gpgpu_shader.c
> @@ -7,6 +7,7 @@
>  
>  #include <i915_drm.h>
>  
> +#include "igt_macros.h"
>  #include "igt_map.h"
>  #include "ioctl_wrappers.h"
>  #include "gpgpu_shader.h"
> diff --git a/lib/gpgpu_shader.h b/lib/gpgpu_shader.h
> index 082cadd3e..0d1c7c8de 100644
> --- a/lib/gpgpu_shader.h
> +++ b/lib/gpgpu_shader.h
> @@ -10,6 +10,8 @@
>  #include <stdint.h>
>  #include <stdlib.h>
>  
> +#include "igt_macros.h"
> +
>  struct intel_bb;
>  struct intel_buf;
>  
> diff --git a/lib/i915/gem_engine_topology.c b/lib/i915/gem_engine_topology.c
> index c25106034..300093c0c 100644
> --- a/lib/i915/gem_engine_topology.c
> +++ b/lib/i915/gem_engine_topology.c
> @@ -27,6 +27,7 @@
>  #include <unistd.h>
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "intel_chipset.h"
>  #include "ioctl_wrappers.h"
> diff --git a/lib/i915/intel_fbc.c b/lib/i915/intel_fbc.c
> index 894293f30..df472f66e 100644
> --- a/lib/i915/intel_fbc.c
> +++ b/lib/i915/intel_fbc.c
> @@ -6,6 +6,7 @@
>  #include <fcntl.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_psr.h"
>  
>  #include "intel_fbc.h"
> diff --git a/lib/i915/intel_memory_region.c b/lib/i915/intel_memory_region.c
> index a1829e799..ac6a362aa 100644
> --- a/lib/i915/intel_memory_region.c
> +++ b/lib/i915/intel_memory_region.c
> @@ -33,6 +33,7 @@
>  #include <pthread.h>
>  
>  #include "i915/gem_create.h"
> +#include "igt_macros.h"
>  #include "intel_reg.h"
>  #include "drmtest.h"
>  #include "ioctl_wrappers.h"
> diff --git a/lib/i915/intel_memory_region.h b/lib/i915/intel_memory_region.h
> index 4641b18c1..983ba7fdc 100644
> --- a/lib/i915/intel_memory_region.h
> +++ b/lib/i915/intel_memory_region.h
> @@ -22,6 +22,7 @@
>   */
>  #include "i915_drm.h"
>  #include "igt_collection.h"
> +#include "igt_macros.h"
>  
>  #ifndef INTEL_MEMORY_REGION_H
>  #define INTEL_MEMORY_REGION_H
> diff --git a/lib/igt_amd.c b/lib/igt_amd.c
> index ba1cfabcf..a116fe641 100644
> --- a/lib/igt_amd.c
> +++ b/lib/igt_amd.c
> @@ -25,6 +25,7 @@
>  
>  #include "igt_amd.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include <amdgpu_drm.h>
>  
> diff --git a/lib/igt_aux.c b/lib/igt_aux.c
> index dec8073d3..0ac9c35c2 100644
> --- a/lib/igt_aux.c
> +++ b/lib/igt_aux.c
> @@ -60,6 +60,7 @@
>  
>  #include "drmtest.h"
>  #include "i915_drm.h"
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "igt_aux.h"
>  #include "igt_debugfs.h"
> diff --git a/lib/igt_color.c b/lib/igt_color.c
> index 582fc6c0c..9982e72ad 100644
> --- a/lib/igt_color.c
> +++ b/lib/igt_color.c
> @@ -15,6 +15,7 @@
>  #include "igt_color.h"
>  #include "igt_color_encoding.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "igt_x86.h"
>  
>  const struct igt_color_tf srgb_eotf = {2.4f, (float)(1/1.055), (float)(0.055/1.055), (float)(1/12.92), 0.04045f, 0, 0};
> diff --git a/lib/igt_color_encoding.c b/lib/igt_color_encoding.c
> index 1d01c7eb0..dd651d107 100644
> --- a/lib/igt_color_encoding.c
> +++ b/lib/igt_color_encoding.c
> @@ -22,6 +22,7 @@
>   */
>  
>  #include "igt_color_encoding.h"
> +#include "igt_macros.h"
>  #include "igt_matrix.h"
>  #include "igt_core.h"
>  #include "igt_fb.h"
> diff --git a/lib/igt_core.c b/lib/igt_core.c
> index 7fbd7a6fb..f5dd8535a 100644
> --- a/lib/igt_core.c
> +++ b/lib/igt_core.c
> @@ -80,6 +80,7 @@
>  #include "igt_sysrq.h"
>  #include "igt_rc.h"
>  #include "igt_list.h"
> +#include "igt_macros.h"
>  #include "igt_map.h"
>  #include "igt_platform_filter.h"
>  #include "igt_device_scan.h"
> diff --git a/lib/igt_device_scan.c b/lib/igt_device_scan.c
> index decf19646..8089b5e6b 100644
> --- a/lib/igt_device_scan.c
> +++ b/lib/igt_device_scan.c
> @@ -27,6 +27,7 @@
>  #include "igt_core.h"
>  #include "igt_device_scan.h"
>  #include "igt_list.h"
> +#include "igt_macros.h"
>  #include "igt_map.h"
>  #include "intel_chipset.h"
>  
> diff --git a/lib/igt_drm_fdinfo.c b/lib/igt_drm_fdinfo.c
> index 056eb2ca8..eecc6d8fb 100644
> --- a/lib/igt_drm_fdinfo.c
> +++ b/lib/igt_drm_fdinfo.c
> @@ -33,6 +33,7 @@
>  #include <unistd.h>
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "igt_drm_fdinfo.h"
>  
> diff --git a/lib/igt_dummyload.c b/lib/igt_dummyload.c
> index 500a7a3fa..5c9d8bcf8 100644
> --- a/lib/igt_dummyload.c
> +++ b/lib/igt_dummyload.c
> @@ -41,6 +41,7 @@
>  #include "igt_device.h"
>  #include "igt_dummyload.h"
>  #include "igt_gt.h"
> +#include "igt_macros.h"
>  #include "igt_vgem.h"
>  #include "intel_allocator.h"
>  #include "intel_chipset.h"
> diff --git a/lib/igt_fb.c b/lib/igt_fb.c
> index e993d7d71..e89812f87 100644
> --- a/lib/igt_fb.c
> +++ b/lib/igt_fb.c
> @@ -35,6 +35,7 @@
>  #include "drmtest.h"
>  #include "i915/gem_create.h"
>  #include "i915/gem_mman.h"
> +#include "igt_macros.h"
>  #include "intel_blt.h"
>  #include "intel_mocs.h"
>  #include "intel_pat.h"
> diff --git a/lib/igt_kms.c b/lib/igt_kms.c
> index d554d42e9..b03b1a91d 100644
> --- a/lib/igt_kms.c
> +++ b/lib/igt_kms.c
> @@ -27,6 +27,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include <assert.h>
>  #include <inttypes.h>
> diff --git a/lib/igt_msm.c b/lib/igt_msm.c
> index a236898b6..f0a6fa4dc 100644
> --- a/lib/igt_msm.c
> +++ b/lib/igt_msm.c
> @@ -34,6 +34,7 @@
>  #include "drmtest.h"
>  #include "igt_aux.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "igt_msm.h"
>  #include "ioctl_wrappers.h"
>  
> diff --git a/lib/igt_pm.c b/lib/igt_pm.c
> index f4d5d5c7b..c6b58c405 100644
> --- a/lib/igt_pm.c
> +++ b/lib/igt_pm.c
> @@ -44,6 +44,7 @@
>  #include "igt_aux.h"
>  #include "igt_device_scan.h"
>  #include "igt_kms.h"
> +#include "igt_macros.h"
>  #include "igt_pci.h"
>  #include "igt_pm.h"
>  #include "igt_sysfs.h"
> diff --git a/lib/igt_power.c b/lib/igt_power.c
> index d3052f3cf..3b4ec2e68 100644
> --- a/lib/igt_power.c
> +++ b/lib/igt_power.c
> @@ -8,6 +8,7 @@
>  
>  #include "igt.h"
>  #include "igt_hwmon.h"
> +#include "igt_macros.h"
>  #include "igt_perf.h"
>  #include "igt_power.h"
>  #include "igt_sysfs.h"
> diff --git a/lib/igt_store.c b/lib/igt_store.c
> index ce29355c3..7bbe61c11 100644
> --- a/lib/igt_store.c
> +++ b/lib/igt_store.c
> @@ -6,6 +6,7 @@
>  #include "i915/gem_create.h"
>  #include "igt_core.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include "igt_store.h"
>  #include "intel_chipset.h"
>  #include "intel_reg.h"
> diff --git a/lib/igt_vmwgfx.c b/lib/igt_vmwgfx.c
> index 6d021045a..40787688c 100644
> --- a/lib/igt_vmwgfx.c
> +++ b/lib/igt_vmwgfx.c
> @@ -4,6 +4,7 @@
>   * “Broadcom” refers to Broadcom Inc. and/or its subsidiaries.
>   */
>  
> +#include "igt_macros.h"
>  #include "igt_vmwgfx.h"
>  
>  /**
> diff --git a/lib/igt_vrr.c b/lib/igt_vrr.c
> index 16c229db5..de8b33160 100644
> --- a/lib/igt_vrr.c
> +++ b/lib/igt_vrr.c
> @@ -5,6 +5,7 @@
>  
>  #include <inttypes.h>
>  
> +#include "igt_macros.h"
>  #include "igt_vrr.h"
>  #include "igt_sysfs.h"
>  
> diff --git a/lib/imagination/pvr_device_info.c b/lib/imagination/pvr_device_info.c
> index 3575d2527..dfb37e0d4 100644
> --- a/lib/imagination/pvr_device_info.c
> +++ b/lib/imagination/pvr_device_info.c
> @@ -10,6 +10,7 @@
>  #include <string.h>
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include "pvr_device_info.h"
>  
>  #include "device_info/g6110.h"
> diff --git a/lib/intel_aux_pgtable.c b/lib/intel_aux_pgtable.c
> index de0740e95..bbf2f7936 100644
> --- a/lib/intel_aux_pgtable.c
> +++ b/lib/intel_aux_pgtable.c
> @@ -2,6 +2,7 @@
>  #include <stdint.h>
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include "intel_aux_pgtable.h"
>  #include "intel_batchbuffer.h"
>  #include "intel_bufops.h"
> diff --git a/lib/intel_batchbuffer.c b/lib/intel_batchbuffer.c
> index 3be3d7f74..429444a6c 100644
> --- a/lib/intel_batchbuffer.c
> +++ b/lib/intel_batchbuffer.c
> @@ -38,6 +38,7 @@
>  #include "i915/gem_mman.h"
>  #include "intel_blt.h"
>  #include "igt_aux.h"
> +#include "igt_macros.h"
>  #include "igt_syncobj.h"
>  #include "intel_batchbuffer.h"
>  #include "intel_bufops.h"
> diff --git a/lib/intel_bufops.c b/lib/intel_bufops.c
> index 2d013ca65..fbd3df9dd 100644
> --- a/lib/intel_bufops.c
> +++ b/lib/intel_bufops.c
> @@ -27,6 +27,7 @@
>  
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_x86.h"
>  #include "intel_bufops.h"
>  #include "intel_mocs.h"
> diff --git a/lib/intel_compute.c b/lib/intel_compute.c
> index 12362742c..5f72f8053 100644
> --- a/lib/intel_compute.c
> +++ b/lib/intel_compute.c
> @@ -13,6 +13,7 @@
>  #include "gen7_media.h"
>  #include "gen8_media.h"
>  #include "gen9_media.h"
> +#include "igt_macros.h"
>  #include "intel_compute.h"
>  #include "intel_mocs.h"
>  #include "lib/igt_syncobj.h"
> diff --git a/lib/monitor_edids/dp_edids.h b/lib/monitor_edids/dp_edids.h
> index 077933812..ddbf736c8 100644
> --- a/lib/monitor_edids/dp_edids.h
> +++ b/lib/monitor_edids/dp_edids.h
> @@ -12,6 +12,7 @@
>  #ifndef TESTS_CHAMELIUM_MONITOR_EDIDS_DP_EDIDS_H_
>  #define TESTS_CHAMELIUM_MONITOR_EDIDS_DP_EDIDS_H_
>  
> +#include "igt_macros.h"
>  #include "monitor_edids_helper.h"
>  
>  monitor_edid DP_EDIDS_4K[] = {
> diff --git a/lib/monitor_edids/hdmi_edids.h b/lib/monitor_edids/hdmi_edids.h
> index 398424177..33262eb0f 100644
> --- a/lib/monitor_edids/hdmi_edids.h
> +++ b/lib/monitor_edids/hdmi_edids.h
> @@ -12,6 +12,7 @@
>  #ifndef TESTS_CHAMELIUM_MONITOR_EDIDS_HDMI_EDIDS_H_
>  #define TESTS_CHAMELIUM_MONITOR_EDIDS_HDMI_EDIDS_H_
>  
> +#include "igt_macros.h"
>  #include "monitor_edids_helper.h"
>  
>  monitor_edid HDMI_EDIDS_4K[] = {
> diff --git a/lib/monitor_edids/monitor_edids_helper.c b/lib/monitor_edids/monitor_edids_helper.c
> index a3434e20f..3553d820c 100644
> --- a/lib/monitor_edids/monitor_edids_helper.c
> +++ b/lib/monitor_edids/monitor_edids_helper.c
> @@ -8,6 +8,7 @@
>   * Authors: Mark Yacoub <markyacoub@chromium.org>
>   */
>  
> +#include "igt_macros.h"
>  #include "monitor_edids_helper.h"
>  
>  #include <stdlib.h>
> diff --git a/lib/tests/igt_abort.c b/lib/tests/igt_abort.c
> index 9947caa2a..1f09f774f 100644
> --- a/lib/tests/igt_abort.c
> +++ b/lib/tests/igt_abort.c
> @@ -24,6 +24,7 @@
>  
>  #include "igt_core.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> diff --git a/lib/tests/igt_assert.c b/lib/tests/igt_assert.c
> index 09d7e6c03..37096f05e 100644
> --- a/lib/tests/igt_assert.c
> +++ b/lib/tests/igt_assert.c
> @@ -35,6 +35,7 @@
>  
>  #include "igt_core.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> diff --git a/lib/tests/igt_conflicting_args.c b/lib/tests/igt_conflicting_args.c
> index b5fe2d781..237905d98 100644
> --- a/lib/tests/igt_conflicting_args.c
> +++ b/lib/tests/igt_conflicting_args.c
> @@ -32,6 +32,7 @@
>  
>  #include "drmtest.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "igt_tests_common.h"
>  
>  static struct option long_options[2];
> diff --git a/lib/tests/igt_describe.c b/lib/tests/igt_describe.c
> index 2a0980929..877f7d0d5 100644
> --- a/lib/tests/igt_describe.c
> +++ b/lib/tests/igt_describe.c
> @@ -26,6 +26,7 @@
>  #include <stdlib.h>
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include "igt_tests_common.h"
>  
>  char prog[] = "igt_describe";
> @@ -107,33 +108,33 @@ __noreturn static void fake_main(void)
>  static const char DESCRIBE_ALL_OUTPUT[] = \
>  	"the top level description\n"
>  	"\n"
> -	"SUB A " __FILE__ ":42:\n"
> +	"SUB A " __FILE__ ":43:\n"
>  	"  Basic A\n"
>  	"\n"
> -	"SUB B " __FILE__ ":51:\n"
> +	"SUB B " __FILE__ ":52:\n"
>  	"  Group with B, C & D\n"
>  	"\n"
>  	"  Basic B\n"
>  	"\n"
> -	"SUB C " __FILE__ ":60:\n"
> +	"SUB C " __FILE__ ":61:\n"
>  	"  Group with B, C & D\n"
>  	"\n"
>  	"  Group with C & D\n"
>  	"\n"
>  	"  Basic C\n"
>  	"\n"
> -	"SUB D " __FILE__ ":64:\n"
> +	"SUB D " __FILE__ ":65:\n"
>  	"  Group with B, C & D\n"
>  	"\n"
>  	"  Group with C & D\n"
>  	"\n"
> -	"SUB E " __FILE__ ":72:\n"
> +	"SUB E " __FILE__ ":73:\n"
>  	"  NO DOCUMENTATION!\n"
>  	"\n"
> -	"SUB F " __FILE__ ":77:\n"
> +	"SUB F " __FILE__ ":78:\n"
>  	"  NO DOCUMENTATION!\n"
>  	"\n"
> -	"SUB G " __FILE__ ":86:\n"
> +	"SUB G " __FILE__ ":87:\n"
>  	"  this description should be so long that it wraps itself nicely in the terminal this\n"
>  	"  description should be so long that it wraps itself nicely in the terminal this description\n"
>  	"  should be so long that it wraps itself nicely in the terminal this description should be so\n"
> @@ -141,17 +142,17 @@ static const char DESCRIBE_ALL_OUTPUT[] = \
>  	"  wraps itself nicely in the terminal this description should be so long that it wraps itself\n"
>  	"  nicely in the terminal\n"
>  	"\n"
> -	"SUB F " __FILE__ ":93:\n"
> +	"SUB F " __FILE__ ":94:\n"
>  	"  verylongwordthatshoudlbeprintedeventhoughitspastthewrppinglimitverylongwordthatshoudlbeprintedeventhoughitspastthewrappinglimit\n"
>  	"  verylongwordthatshoudlbeprintedeventhoughitspastthewrappinglimitverylongwordthatshoudlbeprintedeventhoughitspastthewrappinglimit\n"
>  	"\n"
> -	"SUB G " __FILE__ ":97:\n"
> +	"SUB G " __FILE__ ":98:\n"
>  	"  Subtest with dynamic subsubtests\n\n";
>  
>  static const char JUST_C_OUTPUT[] = \
>  	"the top level description\n"
>  	"\n"
> -	"SUB C " __FILE__ ":60:\n"
> +	"SUB C " __FILE__ ":61:\n"
>  	"  Group with B, C & D\n"
>  	"\n"
>  	"  Group with C & D\n"
> diff --git a/lib/tests/igt_dynamic_subtests.c b/lib/tests/igt_dynamic_subtests.c
> index b18cfae6c..89b17b848 100644
> --- a/lib/tests/igt_dynamic_subtests.c
> +++ b/lib/tests/igt_dynamic_subtests.c
> @@ -26,6 +26,7 @@
>  
>  #include "igt_core.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> diff --git a/lib/tests/igt_exit_handler.c b/lib/tests/igt_exit_handler.c
> index 873acbf91..960ab72b5 100644
> --- a/lib/tests/igt_exit_handler.c
> +++ b/lib/tests/igt_exit_handler.c
> @@ -27,6 +27,7 @@
>  #include <sys/wait.h>
>  #include "igt_core.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> diff --git a/lib/tests/igt_fork.c b/lib/tests/igt_fork.c
> index 163e16a73..379d7c2e3 100644
> --- a/lib/tests/igt_fork.c
> +++ b/lib/tests/igt_fork.c
> @@ -31,6 +31,7 @@
>  
>  #include "igt_core.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> diff --git a/lib/tests/igt_invalid_subtest_name.c b/lib/tests/igt_invalid_subtest_name.c
> index b790482c0..50faef27b 100644
> --- a/lib/tests/igt_invalid_subtest_name.c
> +++ b/lib/tests/igt_invalid_subtest_name.c
> @@ -26,6 +26,7 @@
>  
>  #include "igt_core.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> diff --git a/lib/tests/igt_kms_array_diff.c b/lib/tests/igt_kms_array_diff.c
> index ebdc3b62b..7f85b545f 100644
> --- a/lib/tests/igt_kms_array_diff.c
> +++ b/lib/tests/igt_kms_array_diff.c
> @@ -12,6 +12,7 @@
>  #include "drmtest.h"
>  #include "igt_core.h"
>  #include "igt_kms.h"
> +#include "igt_macros.h"
>  
>  /**
>   * TEST: get_array_diff
> diff --git a/lib/tests/igt_list_only.c b/lib/tests/igt_list_only.c
> index b18d13d3d..769606b6e 100644
> --- a/lib/tests/igt_list_only.c
> +++ b/lib/tests/igt_list_only.c
> @@ -26,6 +26,7 @@
>   */
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  int main(int argc, char **argv)
>  {
> diff --git a/lib/tests/igt_nesting.c b/lib/tests/igt_nesting.c
> index 526c7a75a..08e8e0e4d 100644
> --- a/lib/tests/igt_nesting.c
> +++ b/lib/tests/igt_nesting.c
> @@ -23,6 +23,7 @@
>   */
>  
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "igt_tests_common.h"
>  #include "drmtest.h"
>  
> diff --git a/lib/tests/igt_no_exit.c b/lib/tests/igt_no_exit.c
> index d303eba76..1e712479b 100644
> --- a/lib/tests/igt_no_exit.c
> +++ b/lib/tests/igt_no_exit.c
> @@ -28,6 +28,7 @@
>  #include <sys/wait.h>
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> diff --git a/lib/tests/igt_no_subtest.c b/lib/tests/igt_no_subtest.c
> index 92e6c277e..fc3a2b808 100644
> --- a/lib/tests/igt_no_subtest.c
> +++ b/lib/tests/igt_no_subtest.c
> @@ -26,6 +26,7 @@
>   */
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  int main(int argc, char **argv)
>  {
> diff --git a/lib/tests/igt_segfault.c b/lib/tests/igt_segfault.c
> index 56efa9125..78aba4380 100644
> --- a/lib/tests/igt_segfault.c
> +++ b/lib/tests/igt_segfault.c
> @@ -42,6 +42,7 @@
>  
>  #include "drmtest.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  
>  #include "igt_tests_common.h"
>  
> diff --git a/lib/tests/igt_sysfs_choice.c b/lib/tests/igt_sysfs_choice.c
> index c573a0dff..f7dc5ce19 100644
> --- a/lib/tests/igt_sysfs_choice.c
> +++ b/lib/tests/igt_sysfs_choice.c
> @@ -5,6 +5,7 @@
>  #include <errno.h>
>  #include "drmtest.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "igt_sysfs_choice.h"
>  
> diff --git a/lib/tests/igt_thread.c b/lib/tests/igt_thread.c
> index eb92326dc..6314bf61e 100644
> --- a/lib/tests/igt_thread.c
> +++ b/lib/tests/igt_thread.c
> @@ -26,6 +26,7 @@
>  
>  #include "drmtest.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "igt_tests_common.h"
>  
>  char prog[] = "igt_thread";
> diff --git a/lib/xe/xe_legacy.c b/lib/xe/xe_legacy.c
> index e9fde2b6e..fb54b4e77 100644
> --- a/lib/xe/xe_legacy.c
> +++ b/lib/xe/xe_legacy.c
> @@ -3,6 +3,7 @@
>   * Copyright © 2025 Intel Corporation
>   */
>  
> +#include "igt_macros.h"
>  #include "intel_pat.h"
>  #include "lib/igt_syncobj.h"
>  #include "linux_scaffold.h"
> diff --git a/lib/xe/xe_oa.c b/lib/xe/xe_oa.c
> index 891f4868a..7c135e2d6 100644
> --- a/lib/xe/xe_oa.c
> +++ b/lib/xe/xe_oa.c
> @@ -17,6 +17,7 @@
>  #include <unistd.h>
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "intel_hwconfig_types.h"
>  #include "ioctl_wrappers.h"
> diff --git a/lib/xe/xe_query.c b/lib/xe/xe_query.c
> index 7a930f57e..cc6394646 100644
> --- a/lib/xe/xe_query.c
> +++ b/lib/xe/xe_query.c
> @@ -21,6 +21,7 @@
>  
>  #include "drmtest.h"
>  #include "igt_debugfs.h"
> +#include "igt_macros.h"
>  #include "ioctl_wrappers.h"
>  #include "igt_map.h"
>  #include "intel_common.h"
> diff --git a/lib/xe/xe_spin.c b/lib/xe/xe_spin.c
> index 6bedf13e5..f95de23b8 100644
> --- a/lib/xe/xe_spin.c
> +++ b/lib/xe/xe_spin.c
> @@ -12,6 +12,7 @@
>  #include "drmtest.h"
>  #include "igt.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "igt_syncobj.h"
>  #include "intel_reg.h"
>  
> diff --git a/lib/xe/xe_sriov_provisioning.c b/lib/xe/xe_sriov_provisioning.c
> index f8dda09fb..db0e11bb1 100644
> --- a/lib/xe/xe_sriov_provisioning.c
> +++ b/lib/xe/xe_sriov_provisioning.c
> @@ -8,6 +8,7 @@
>  #include "drmtest.h"
>  #include "igt_core.h"
>  #include "igt_debugfs.h"
> +#include "igt_macros.h"
>  #include "igt_sriov_device.h"
>  #include "igt_sysfs.h"
>  #include "igt_sysfs_choice.h"
> diff --git a/lib/xe/xe_util.h b/lib/xe/xe_util.h
> index d4e5e8b03..67fd2a945 100644
> --- a/lib/xe/xe_util.h
> +++ b/lib/xe/xe_util.h
> @@ -13,6 +13,7 @@
>  #include <stdint.h>
>  #include <xe_drm.h>
>  
> +#include "igt_macros.h"
>  #include "xe_query.h"
>  
>  #define XE_IS_SYSMEM_MEMORY_REGION(fd, region) \
> diff --git a/runner/runner_json_tests.c b/runner/runner_json_tests.c
> index e485d699e..df224dd5e 100644
> --- a/runner/runner_json_tests.c
> +++ b/runner/runner_json_tests.c
> @@ -5,6 +5,7 @@
>  #include <jansson.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "resultgen.h"
>  
>  static char testdatadir[] = JSON_TESTS_DIRECTORY;
> diff --git a/runner/runner_tests.c b/runner/runner_tests.c
> index 798fee8ef..ab64c281a 100644
> --- a/runner/runner_tests.c
> +++ b/runner/runner_tests.c
> @@ -7,6 +7,7 @@
>  #include <jansson.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "runnercomms.h"
>  
>  #include "settings.h"
> diff --git a/tests/amdgpu/amd_color.c b/tests/amdgpu/amd_color.c
> index eb1eb581a..5577c13dd 100644
> --- a/tests/amdgpu/amd_color.c
> +++ b/tests/amdgpu/amd_color.c
> @@ -21,6 +21,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  
>  IGT_TEST_DESCRIPTION("Test Color Features for DRM conformance");
>  
> diff --git a/tests/amdgpu/amd_cursor_overlay.c b/tests/amdgpu/amd_cursor_overlay.c
> index 7af48d74a..0d0c72c5a 100644
> --- a/tests/amdgpu/amd_cursor_overlay.c
> +++ b/tests/amdgpu/amd_cursor_overlay.c
> @@ -7,6 +7,7 @@
>  #include "igt_kms.h"
>  #include "amdgpu_drm.h"
>  #include "amdgpu.h"
> +#include "igt_macros.h"
>  
>  /*
>   * Only two ASICs of FAMILY_RV are DCN 2.1.
> diff --git a/tests/amdgpu/amd_dispatch.c b/tests/amdgpu/amd_dispatch.c
> index f87c66c76..8e2fb6371 100644
> --- a/tests/amdgpu/amd_dispatch.c
> +++ b/tests/amdgpu/amd_dispatch.c
> @@ -8,6 +8,7 @@
>  #include <fcntl.h>
>  #include <sys/stat.h>
>  #include <sys/sysmacros.h>
> +#include "igt_macros.h"
>  #include "lib/amdgpu/amd_memory.h"
>  #include "lib/amdgpu/amd_command_submission.h"
>  #include "lib/amdgpu/compute_utils/amd_dispatch_helpers.h"
> diff --git a/tests/amdgpu/amd_dp_dsc.c b/tests/amdgpu/amd_dp_dsc.c
> index 6c8e76e00..28e555335 100644
> --- a/tests/amdgpu/amd_dp_dsc.c
> +++ b/tests/amdgpu/amd_dp_dsc.c
> @@ -22,6 +22,7 @@
>  
>  #include "igt.h"
>  #include "igt_amd.h"
> +#include "igt_macros.h"
>  #include "sw_sync.h"
>  #include <fcntl.h>
>  #include <signal.h>
> diff --git a/tests/amdgpu/amd_fuzzing.c b/tests/amdgpu/amd_fuzzing.c
> index 17b242644..e83ec4607 100644
> --- a/tests/amdgpu/amd_fuzzing.c
> +++ b/tests/amdgpu/amd_fuzzing.c
> @@ -37,6 +37,7 @@
>   *   not general malformed-argument fuzzing.
>   */
>  
> +#include "igt_macros.h"
>  #include "lib/amdgpu/amd_memory.h"
>  #include "lib/amdgpu/amd_gfx.h"
>  #include "lib/amdgpu/amd_ip_blocks.h"
> diff --git a/tests/amdgpu/amd_link_settings.c b/tests/amdgpu/amd_link_settings.c
> index ae5f4bb5e..606461088 100644
> --- a/tests/amdgpu/amd_link_settings.c
> +++ b/tests/amdgpu/amd_link_settings.c
> @@ -22,6 +22,7 @@
>  
>  #include "igt.h"
>  #include "igt_amd.h"
> +#include "igt_macros.h"
>  
>  typedef struct
>  {
> diff --git a/tests/amdgpu/amd_plane.c b/tests/amdgpu/amd_plane.c
> index 0e849b9b4..55a9ecad8 100644
> --- a/tests/amdgpu/amd_plane.c
> +++ b/tests/amdgpu/amd_plane.c
> @@ -21,6 +21,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "libdrm/amdgpu.h"
>  #include "libdrm/amdgpu_drm.h"
>  
> diff --git a/tests/amdgpu/amd_queue_reset.c b/tests/amdgpu/amd_queue_reset.c
> index f984c3326..e731fe71b 100644
> --- a/tests/amdgpu/amd_queue_reset.c
> +++ b/tests/amdgpu/amd_queue_reset.c
> @@ -18,6 +18,7 @@
>  
>  #include "igt.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "lib/amdgpu/amd_PM4.h"
>  #include "lib/amdgpu/amd_ip_blocks.h"
> diff --git a/tests/amdgpu/amd_ras.c b/tests/amdgpu/amd_ras.c
> index 380fe80c5..87bd3dfbb 100644
> --- a/tests/amdgpu/amd_ras.c
> +++ b/tests/amdgpu/amd_ras.c
> @@ -10,6 +10,7 @@
>  
>  #include <amdgpu.h>
>  #include "amdgpu_drm.h"
> +#include "igt_macros.h"
>  
>  #include "igt.h"
>  #include "lib/amdgpu/amd_ip_blocks.h"
> diff --git a/tests/amdgpu/amd_spm.c b/tests/amdgpu/amd_spm.c
> index 911954f3a..fe74a10fd 100644
> --- a/tests/amdgpu/amd_spm.c
> +++ b/tests/amdgpu/amd_spm.c
> @@ -2,6 +2,7 @@
>  /* Copyright 2026 Advanced Micro Devices, Inc. */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/amdgpu/amd_ip_blocks.h"
>  #include "lib/amdgpu/amd_spm.h"
>  #include "lib/amdgpu/amd_memory.h"
> diff --git a/tests/amdgpu/amd_vpe.c b/tests/amdgpu/amd_vpe.c
> index 45c1becac..aea6e5583 100644
> --- a/tests/amdgpu/amd_vpe.c
> +++ b/tests/amdgpu/amd_vpe.c
> @@ -5,6 +5,7 @@
>  
>  #include "amdgpu_drm.h"
>  #include "amd_vpe.h"
> +#include "igt_macros.h"
>  
>  #include "igt.h"
>  
> diff --git a/tests/chamelium/kms_chamelium_color.c b/tests/chamelium/kms_chamelium_color.c
> index 31629ec58..dfbac2d81 100644
> --- a/tests/chamelium/kms_chamelium_color.c
> +++ b/tests/chamelium/kms_chamelium_color.c
> @@ -30,6 +30,7 @@
>   * Mega feature: Color Management
>   */
>  
> +#include "igt_macros.h"
>  #include "kms_color_helper.h"
>  #include "kms_chamelium_helper.h"
>  
> diff --git a/tests/chamelium/kms_chamelium_color_pipeline.c b/tests/chamelium/kms_chamelium_color_pipeline.c
> index 908508888..11df5f8ca 100644
> --- a/tests/chamelium/kms_chamelium_color_pipeline.c
> +++ b/tests/chamelium/kms_chamelium_color_pipeline.c
> @@ -11,6 +11,7 @@
>   * Mega feature: Color Management
>   */
>  
> +#include "igt_macros.h"
>  #include "kms_chamelium_helper.h"
>  #include "kms_color_helper.h"
>  #include "kms_colorop_helper.h"
> diff --git a/tests/chamelium/kms_chamelium_edid.c b/tests/chamelium/kms_chamelium_edid.c
> index e014ba3aa..50c18e242 100644
> --- a/tests/chamelium/kms_chamelium_edid.c
> +++ b/tests/chamelium/kms_chamelium_edid.c
> @@ -38,6 +38,7 @@
>  #include <stdatomic.h>
>  #include <xf86drmMode.h>
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  
>  #include "config.h"
>  #include "igt.h"
> diff --git a/tests/dmabuf_sync_file.c b/tests/dmabuf_sync_file.c
> index 118727697..d828c8120 100644
> --- a/tests/dmabuf_sync_file.c
> +++ b/tests/dmabuf_sync_file.c
> @@ -4,6 +4,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_vgem.h"
>  #include "sw_sync.h"
>  #include "dmabuf_sync_file.h"
> diff --git a/tests/drm_virtgpu.c b/tests/drm_virtgpu.c
> index f4b35d4df..9a2cf5650 100644
> --- a/tests/drm_virtgpu.c
> +++ b/tests/drm_virtgpu.c
> @@ -22,6 +22,7 @@
>  #include <sys/ioctl.h>
>  
>  #include "drm.h"
> +#include "igt_macros.h"
>  #include "virtgpu_drm.h"
>  #include "igt.h"
>  
> diff --git a/tests/fbdev.c b/tests/fbdev.c
> index a1f855ea4..6cd878ff4 100644
> --- a/tests/fbdev.c
> +++ b/tests/fbdev.c
> @@ -29,6 +29,7 @@
>   * Mega feature: General Display Features
>   */
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include "igt.h"
>  
> diff --git a/tests/imagination/pvr_dev_query.c b/tests/imagination/pvr_dev_query.c
> index 8995ea777..e75927153 100644
> --- a/tests/imagination/pvr_dev_query.c
> +++ b/tests/imagination/pvr_dev_query.c
> @@ -6,6 +6,7 @@
>  #include <unistd.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_pvr.h"
>  
>  #include "pvr_drm.h"
> diff --git a/tests/imagination/pvr_heap_info.c b/tests/imagination/pvr_heap_info.c
> index 9b98d5cbd..11afa2673 100644
> --- a/tests/imagination/pvr_heap_info.c
> +++ b/tests/imagination/pvr_heap_info.c
> @@ -6,6 +6,7 @@
>  #include <stdint.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_pvr.h"
>  
>  #include "pvr_drm.h"
> diff --git a/tests/imagination/pvr_hwrt.c b/tests/imagination/pvr_hwrt.c
> index e6d944fed..8c8143bfc 100644
> --- a/tests/imagination/pvr_hwrt.c
> +++ b/tests/imagination/pvr_hwrt.c
> @@ -6,6 +6,7 @@
>  #include <stdint.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_pvr.h"
>  
>  #include "pvr_drm.h"
> diff --git a/tests/imagination/pvr_submit_jobs.c b/tests/imagination/pvr_submit_jobs.c
> index 21ccb03fd..d0ac5d2bd 100644
> --- a/tests/imagination/pvr_submit_jobs.c
> +++ b/tests/imagination/pvr_submit_jobs.c
> @@ -2,6 +2,7 @@
>  /* Copyright (c) 2026 Imagination Technologies Ltd. All Rights Reserved */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_pvr.h"
>  
>  #include "pvr_drm.h"
> diff --git a/tests/imagination/pvr_vm_map.c b/tests/imagination/pvr_vm_map.c
> index c74cc4f62..3a6c28c5f 100644
> --- a/tests/imagination/pvr_vm_map.c
> +++ b/tests/imagination/pvr_vm_map.c
> @@ -7,6 +7,7 @@
>  #include <unistd.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_os.h"
>  #include "igt_pvr.h"
>  #include "igt_sizes.h"
> diff --git a/tests/intel/api_intel_allocator.c b/tests/intel/api_intel_allocator.c
> index 464576d1b..6370b3635 100644
> --- a/tests/intel/api_intel_allocator.c
> +++ b/tests/intel/api_intel_allocator.c
> @@ -8,6 +8,7 @@
>  #include "i915/gem_create.h"
>  #include "igt.h"
>  #include "igt_aux.h"
> +#include "igt_macros.h"
>  #include "intel_allocator.h"
>  #include "intel_pat.h"
>  #include "xe/xe_ioctl.h"
> diff --git a/tests/intel/api_intel_bb.c b/tests/intel/api_intel_bb.c
> index 67e923cef..c5fca2f2b 100644
> --- a/tests/intel/api_intel_bb.c
> +++ b/tests/intel/api_intel_bb.c
> @@ -25,6 +25,7 @@
>  #include "igt_crc.h"
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
> +#include "igt_macros.h"
>  #include <unistd.h>
>  #include <stdlib.h>
>  #include <stdio.h>
> diff --git a/tests/intel/gem_bad_reloc.c b/tests/intel/gem_bad_reloc.c
> index 8a5f4eae4..3b1a1dbed 100644
> --- a/tests/intel/gem_bad_reloc.c
> +++ b/tests/intel/gem_bad_reloc.c
> @@ -41,6 +41,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  /**
>   * TEST: gem bad reloc
>   * Description: Simulates SNA behaviour using negative self-relocations for
> diff --git a/tests/intel/gem_blits.c b/tests/intel/gem_blits.c
> index 3f7fb1564..8e7da28d9 100644
> --- a/tests/intel/gem_blits.c
> +++ b/tests/intel/gem_blits.c
> @@ -22,6 +22,7 @@
>   *
>   */
>  
> +#include "igt_macros.h"
>  #include "intel_batchbuffer.h"
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
> diff --git a/tests/intel/gem_close.c b/tests/intel/gem_close.c
> index 23bfe25dd..1184687b4 100644
> --- a/tests/intel/gem_close.c
> +++ b/tests/intel/gem_close.c
> @@ -24,6 +24,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_types.h"
>  /**
>   * TEST: gem close
> diff --git a/tests/intel/gem_create.c b/tests/intel/gem_create.c
> index 51ae3e90b..6b5667460 100644
> --- a/tests/intel/gem_create.c
> +++ b/tests/intel/gem_create.c
> @@ -48,6 +48,7 @@
>  
>  #include "drm.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include "ioctl_wrappers.h"
>  #include "intel_batchbuffer.h"
>  #include "intel_io.h"
> diff --git a/tests/intel/gem_ctx_create.c b/tests/intel/gem_ctx_create.c
> index be7d46571..a0fbd4a56 100644
> --- a/tests/intel/gem_ctx_create.c
> +++ b/tests/intel/gem_ctx_create.c
> @@ -33,6 +33,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_rand.h"
>  #include "sw_sync.h"
>  /**
> diff --git a/tests/intel/gem_ctx_isolation.c b/tests/intel/gem_ctx_isolation.c
> index e1585cbc6..7869a6cde 100644
> --- a/tests/intel/gem_ctx_isolation.c
> +++ b/tests/intel/gem_ctx_isolation.c
> @@ -25,6 +25,7 @@
>  #include "i915/gem_create.h"
>  #include "igt.h"
>  #include "igt_dummyload.h"
> +#include "igt_macros.h"
>  #include "igt_types.h"
>  /**
>   * TEST: gem ctx isolation
> diff --git a/tests/intel/gem_ctx_param.c b/tests/intel/gem_ctx_param.c
> index 30463209b..0e2f4dba7 100644
> --- a/tests/intel/gem_ctx_param.c
> +++ b/tests/intel/gem_ctx_param.c
> @@ -30,6 +30,7 @@
>  #include "igt.h"
>  #include "i915/gem_create.h"
>  #include "i915/gem_vm.h"
> +#include "igt_macros.h"
>  /**
>   * TEST: gem ctx param
>   * Description: Basic test for context set/get param input validation.
> diff --git a/tests/intel/gem_ctx_persistence.c b/tests/intel/gem_ctx_persistence.c
> index 6645743a9..85e24a104 100644
> --- a/tests/intel/gem_ctx_persistence.c
> +++ b/tests/intel/gem_ctx_persistence.c
> @@ -40,6 +40,7 @@
>  #include "igt_debugfs.h"
>  #include "igt_dummyload.h"
>  #include "igt_gt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "igt_params.h"
>  #include "ioctl_wrappers.h" /* gem_wait()! */
> diff --git a/tests/intel/gem_ctx_shared.c b/tests/intel/gem_ctx_shared.c
> index fc15ecd1f..cb41b0e57 100644
> --- a/tests/intel/gem_ctx_shared.c
> +++ b/tests/intel/gem_ctx_shared.c
> @@ -42,6 +42,7 @@
>  #include "i915/gem_engine_topology.h"
>  #include "i915/gem_vm.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_types.h"
>  #include "igt_rand.h"
>  #include "igt_vgem.h"
> diff --git a/tests/intel/gem_ctx_switch.c b/tests/intel/gem_ctx_switch.c
> index 2c1b84bbe..184908de1 100644
> --- a/tests/intel/gem_ctx_switch.c
> +++ b/tests/intel/gem_ctx_switch.c
> @@ -45,6 +45,7 @@
>  #include "i915/gem_ring.h"
>  #include "i915/gem_vm.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  /**
>   * TEST: gem ctx switch
>   * Feature: context feature
> diff --git a/tests/intel/gem_eio.c b/tests/intel/gem_eio.c
> index 729aaf7cc..81c9af101 100644
> --- a/tests/intel/gem_eio.c
> +++ b/tests/intel/gem_eio.c
> @@ -50,6 +50,7 @@
>  #include "igt_dummyload.h"
>  #include "igt_fb.h"
>  #include "igt_kms.h"
> +#include "igt_macros.h"
>  #include "igt_stats.h"
>  #include "igt_sysfs.h"
>  #include "sw_sync.h"
> diff --git a/tests/intel/gem_exec_await.c b/tests/intel/gem_exec_await.c
> index 6a71893d1..07ac67f19 100644
> --- a/tests/intel/gem_exec_await.c
> +++ b/tests/intel/gem_exec_await.c
> @@ -34,6 +34,7 @@
>  #include "i915/gem_vm.h"
>  #include "igt_aux.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "igt_rand.h"
>  #include "igt_sysfs.h"
>  #include "igt_types.h"
> diff --git a/tests/intel/gem_exec_balancer.c b/tests/intel/gem_exec_balancer.c
> index 19c612bb3..d107762c7 100644
> --- a/tests/intel/gem_exec_balancer.c
> +++ b/tests/intel/gem_exec_balancer.c
> @@ -34,6 +34,7 @@
>  #include "i915/gem_vm.h"
>  #include "igt.h"
>  #include "igt_gt.h"
> +#include "igt_macros.h"
>  #include "igt_perf.h"
>  #include "igt_sysfs.h"
>  #include "igt_types.h"
> diff --git a/tests/intel/gem_exec_capture.c b/tests/intel/gem_exec_capture.c
> index 15058e28d..ef57ddd9e 100644
> --- a/tests/intel/gem_exec_capture.c
> +++ b/tests/intel/gem_exec_capture.c
> @@ -30,6 +30,7 @@
>  #include "i915/gem_create.h"
>  #include "igt.h"
>  #include "igt_device.h"
> +#include "igt_macros.h"
>  #include "igt_rand.h"
>  #include "igt_sysfs.h"
>  /**
> diff --git a/tests/intel/gem_exec_endless.c b/tests/intel/gem_exec_endless.c
> index f3ed8556c..462222f4a 100644
> --- a/tests/intel/gem_exec_endless.c
> +++ b/tests/intel/gem_exec_endless.c
> @@ -27,6 +27,7 @@
>  #include "i915/gem_create.h"
>  #include "igt.h"
>  #include "igt_device.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "igt_types.h"
>  #include "sw_sync.h"
> diff --git a/tests/intel/gem_exec_fair.c b/tests/intel/gem_exec_fair.c
> index ac23714b7..d8fa9077f 100644
> --- a/tests/intel/gem_exec_fair.c
> +++ b/tests/intel/gem_exec_fair.c
> @@ -4,6 +4,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include <poll.h>
>  #include <pthread.h>
> diff --git a/tests/intel/gem_exec_fence.c b/tests/intel/gem_exec_fence.c
> index bc2755031..08eb9b326 100644
> --- a/tests/intel/gem_exec_fence.c
> +++ b/tests/intel/gem_exec_fence.c
> @@ -29,6 +29,7 @@
>  #include "i915/gem_create.h"
>  #include "igt.h"
>  #include "igt_dummyload.h"
> +#include "igt_macros.h"
>  #include "igt_store.h"
>  #include "igt_syncobj.h"
>  #include "igt_sysfs.h"
> diff --git a/tests/intel/gem_exec_latency.c b/tests/intel/gem_exec_latency.c
> index 36ad5d23a..6cb5fa233 100644
> --- a/tests/intel/gem_exec_latency.c
> +++ b/tests/intel/gem_exec_latency.c
> @@ -38,6 +38,7 @@
>  #include <sched.h>
>  
>  #include "drm.h"
> +#include "igt_macros.h"
>  
>  #include "igt.h"
>  #include "igt_device.h"
> diff --git a/tests/intel/gem_exec_nop.c b/tests/intel/gem_exec_nop.c
> index 975ec35d0..d362121c9 100644
> --- a/tests/intel/gem_exec_nop.c
> +++ b/tests/intel/gem_exec_nop.c
> @@ -44,6 +44,7 @@
>  #include "i915/gem_create.h"
>  #include "igt.h"
>  #include "igt_device.h"
> +#include "igt_macros.h"
>  #include "igt_rand.h"
>  #include "igt_sysfs.h"
>  #include "intel_ctx.h"
> diff --git a/tests/intel/gem_exec_params.c b/tests/intel/gem_exec_params.c
> index c405190a0..7a0d38ca4 100644
> --- a/tests/intel/gem_exec_params.c
> +++ b/tests/intel/gem_exec_params.c
> @@ -43,6 +43,7 @@
>  #include "i915/gem_ring.h"
>  #include "igt.h"
>  #include "igt_device.h"
> +#include "igt_macros.h"
>  #include "sw_sync.h"
>  /**
>   * TEST: gem exec params
> diff --git a/tests/intel/gem_exec_reloc.c b/tests/intel/gem_exec_reloc.c
> index e480337a0..16811e537 100644
> --- a/tests/intel/gem_exec_reloc.c
> +++ b/tests/intel/gem_exec_reloc.c
> @@ -30,6 +30,7 @@
>  #include "igt_device.h"
>  #include "igt_dummyload.h"
>  #include "igt_kms.h"
> +#include "igt_macros.h"
>  #include "sw_sync.h"
>  /**
>   * TEST: gem exec reloc
> diff --git a/tests/intel/gem_exec_schedule.c b/tests/intel/gem_exec_schedule.c
> index da88e81a6..f7aa522af 100644
> --- a/tests/intel/gem_exec_schedule.c
> +++ b/tests/intel/gem_exec_schedule.c
> @@ -22,6 +22,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include <linux/userfaultfd.h>
>  
> diff --git a/tests/intel/gem_fenced_exec_thrash.c b/tests/intel/gem_fenced_exec_thrash.c
> index 59aa32bbd..2db0ba3cf 100644
> --- a/tests/intel/gem_fenced_exec_thrash.c
> +++ b/tests/intel/gem_fenced_exec_thrash.c
> @@ -33,6 +33,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  /**
>   * TEST: gem fenced exec thrash
>   * Description: Test execbuf fence accounting.
> diff --git a/tests/intel/gem_gtt_hog.c b/tests/intel/gem_gtt_hog.c
> index c2853665f..ab8893679 100644
> --- a/tests/intel/gem_gtt_hog.c
> +++ b/tests/intel/gem_gtt_hog.c
> @@ -42,6 +42,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  /**
>   * TEST: gem gtt hog
>   * Category: Core
> diff --git a/tests/intel/gem_linear_blits.c b/tests/intel/gem_linear_blits.c
> index c1733138b..2130a3cfc 100644
> --- a/tests/intel/gem_linear_blits.c
> +++ b/tests/intel/gem_linear_blits.c
> @@ -47,6 +47,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_types.h"
>  #include "intel_blt.h"
>  /**
> diff --git a/tests/intel/gem_mmap.c b/tests/intel/gem_mmap.c
> index 9fb188567..bdb006588 100644
> --- a/tests/intel/gem_mmap.c
> +++ b/tests/intel/gem_mmap.c
> @@ -26,6 +26,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <unistd.h>
>  #include <stdlib.h>
>  #include <stdio.h>
> diff --git a/tests/intel/gem_mmap_gtt.c b/tests/intel/gem_mmap_gtt.c
> index 51f2a5fee..95572dd1d 100644
> --- a/tests/intel/gem_mmap_gtt.c
> +++ b/tests/intel/gem_mmap_gtt.c
> @@ -40,6 +40,7 @@
>  #include <sys/stat.h>
>  #include <sys/wait.h>
>  #include "drm.h"
> +#include "igt_macros.h"
>  
>  #include "i915/gem_create.h"
>  #include "igt.h"
> diff --git a/tests/intel/gem_mmap_offset.c b/tests/intel/gem_mmap_offset.c
> index d3c56ab40..a699ba791 100644
> --- a/tests/intel/gem_mmap_offset.c
> +++ b/tests/intel/gem_mmap_offset.c
> @@ -32,6 +32,7 @@
>  #include <sys/wait.h>
>  #include <unistd.h>
>  #include "drm.h"
> +#include "igt_macros.h"
>  
>  #include "i915/gem_create.h"
>  #include "i915/intel_memory_region.h"
> diff --git a/tests/intel/gem_mmap_wc.c b/tests/intel/gem_mmap_wc.c
> index c56fefda2..b1dc4efaf 100644
> --- a/tests/intel/gem_mmap_wc.c
> +++ b/tests/intel/gem_mmap_wc.c
> @@ -26,6 +26,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <unistd.h>
>  #include <stdlib.h>
>  #include <stdio.h>
> diff --git a/tests/intel/gem_render_copy.c b/tests/intel/gem_render_copy.c
> index 5e7941d5a..3a8f2ef2f 100644
> --- a/tests/intel/gem_render_copy.c
> +++ b/tests/intel/gem_render_copy.c
> @@ -46,6 +46,7 @@
>  
>  #include "i915/gem.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_x86.h"
>  #include "intel_bufops.h"
>  /**
> diff --git a/tests/intel/gem_reset_stats.c b/tests/intel/gem_reset_stats.c
> index b6cd44001..2b309f65f 100644
> --- a/tests/intel/gem_reset_stats.c
> +++ b/tests/intel/gem_reset_stats.c
> @@ -45,6 +45,7 @@
>  #include "i915/gem_create.h"
>  #include "i915/gem_ring.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "sw_sync.h"
>  /**
> diff --git a/tests/intel/gem_softpin.c b/tests/intel/gem_softpin.c
> index 3fafde94b..18b11aa43 100644
> --- a/tests/intel/gem_softpin.c
> +++ b/tests/intel/gem_softpin.c
> @@ -29,6 +29,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_rand.h"
>  #include "intel_allocator.h"
>  /**
> diff --git a/tests/intel/gem_sync.c b/tests/intel/gem_sync.c
> index c6063e8f7..e60a90b5a 100644
> --- a/tests/intel/gem_sync.c
> +++ b/tests/intel/gem_sync.c
> @@ -31,6 +31,7 @@
>  #include "igt_dummyload.h"
>  #include "igt_gt.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  /**
>   * TEST: gem sync
> diff --git a/tests/intel/gem_tiled_fence_blits.c b/tests/intel/gem_tiled_fence_blits.c
> index 4eb1194c1..5644c1ea6 100644
> --- a/tests/intel/gem_tiled_fence_blits.c
> +++ b/tests/intel/gem_tiled_fence_blits.c
> @@ -44,6 +44,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_x86.h"
>  /**
>   * TEST: gem tiled fence blits
> diff --git a/tests/intel/gem_unfence_active_buffers.c b/tests/intel/gem_unfence_active_buffers.c
> index 924afcbc8..0188293bc 100644
> --- a/tests/intel/gem_unfence_active_buffers.c
> +++ b/tests/intel/gem_unfence_active_buffers.c
> @@ -52,6 +52,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  /**
>   * TEST: gem unfence active buffers
>   * Description: Check for use-after-free in the fence stealing code.
> diff --git a/tests/intel/gem_unref_active_buffers.c b/tests/intel/gem_unref_active_buffers.c
> index a778c6881..1c1da38e1 100644
> --- a/tests/intel/gem_unref_active_buffers.c
> +++ b/tests/intel/gem_unref_active_buffers.c
> @@ -41,6 +41,7 @@
>  #include "igt.h"
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
> +#include "igt_macros.h"
>  /**
>   * TEST: gem unref active buffers
>   * Description: Test unreferencing of active buffers.
> diff --git a/tests/intel/gem_userptr_blits.c b/tests/intel/gem_userptr_blits.c
> index d8d227100..bcb035a3f 100644
> --- a/tests/intel/gem_userptr_blits.c
> +++ b/tests/intel/gem_userptr_blits.c
> @@ -57,6 +57,7 @@
>  
>  #include "drm.h"
>  #include "i915_drm.h"
> +#include "igt_macros.h"
>  
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
> diff --git a/tests/intel/gem_workarounds.c b/tests/intel/gem_workarounds.c
> index 07f0a7da6..388c5147d 100644
> --- a/tests/intel/gem_workarounds.c
> +++ b/tests/intel/gem_workarounds.c
> @@ -31,6 +31,7 @@
>  #include "i915/gem_create.h"
>  #include "igt.h"
>  #include "igt_device.h"
> +#include "igt_macros.h"
>  #include "igt_types.h"
>  /**
>   * TEST: gem workarounds
> diff --git a/tests/intel/gen7_exec_parse.c b/tests/intel/gen7_exec_parse.c
> index b9f5de234..86196bced 100644
> --- a/tests/intel/gen7_exec_parse.c
> +++ b/tests/intel/gen7_exec_parse.c
> @@ -33,6 +33,7 @@
>  #include "igt_device.h"
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
> +#include "igt_macros.h"
>  #include "sw_sync.h"
>  /**
>   * TEST: gen7 exec parse
> diff --git a/tests/intel/gen9_exec_parse.c b/tests/intel/gen9_exec_parse.c
> index 961bf5e46..d1a9b2a4b 100644
> --- a/tests/intel/gen9_exec_parse.c
> +++ b/tests/intel/gen9_exec_parse.c
> @@ -32,6 +32,7 @@
>  #include "i915/gem_create.h"
>  #include "i915/gem_submission.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "sw_sync.h"
>  /**
>   * TEST: gen9 exec parse
> diff --git a/tests/intel/i915_drm_fdinfo.c b/tests/intel/i915_drm_fdinfo.c
> index d8158afdf..41e9e2444 100644
> --- a/tests/intel/i915_drm_fdinfo.c
> +++ b/tests/intel/i915_drm_fdinfo.c
> @@ -32,6 +32,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "i915/gem_vm.h"
> +#include "igt_macros.h"
>  #include "intel_ctx.h"
>  /**
>   * TEST: i915 drm fdinfo
> diff --git a/tests/intel/i915_module_load.c b/tests/intel/i915_module_load.c
> index 68e238646..c86c22583 100644
> --- a/tests/intel/i915_module_load.c
> +++ b/tests/intel/i915_module_load.c
> @@ -21,6 +21,7 @@
>   * IN THE SOFTWARE.
>   */
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <dirent.h>
>  #include <sys/utsname.h>
>  /**
> diff --git a/tests/intel/i915_pm_rc6_residency.c b/tests/intel/i915_pm_rc6_residency.c
> index 346796fb2..a273dba5c 100644
> --- a/tests/intel/i915_pm_rc6_residency.c
> +++ b/tests/intel/i915_pm_rc6_residency.c
> @@ -37,6 +37,7 @@
>  #include "i915/gem_create.h"
>  #include "igt.h"
>  #include "igt_debugfs.h"
> +#include "igt_macros.h"
>  #include "igt_perf.h"
>  #include "igt_power.h"
>  #include "igt_sysfs.h"
> diff --git a/tests/intel/i915_pm_rpm.c b/tests/intel/i915_pm_rpm.c
> index d46229d45..4282a5911 100644
> --- a/tests/intel/i915_pm_rpm.c
> +++ b/tests/intel/i915_pm_rpm.c
> @@ -26,6 +26,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include <stdio.h>
>  #include <stdint.h>
> diff --git a/tests/intel/i915_pm_rps.c b/tests/intel/i915_pm_rps.c
> index f97a716be..34705e3ca 100644
> --- a/tests/intel/i915_pm_rps.c
> +++ b/tests/intel/i915_pm_rps.c
> @@ -41,6 +41,7 @@
>  #include "igt.h"
>  #include "igt_aux.h"
>  #include "igt_dummyload.h"
> +#include "igt_macros.h"
>  #include "igt_perf.h"
>  #include "igt_rand.h"
>  #include "igt_sysfs.h"
> diff --git a/tests/intel/i915_query.c b/tests/intel/i915_query.c
> index 7b2549611..09f059aca 100644
> --- a/tests/intel/i915_query.c
> +++ b/tests/intel/i915_query.c
> @@ -22,6 +22,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "intel_hwconfig_types.h"
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
> diff --git a/tests/intel/kms_big_fb.c b/tests/intel/kms_big_fb.c
> index c99cf51df..e02786cf3 100644
> --- a/tests/intel/kms_big_fb.c
> +++ b/tests/intel/kms_big_fb.c
> @@ -30,6 +30,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <errno.h>
>  #include <stdbool.h>
>  #include <stdio.h>
> diff --git a/tests/intel/kms_busy.c b/tests/intel/kms_busy.c
> index 60e12e728..a8eb4bf33 100644
> --- a/tests/intel/kms_busy.c
> +++ b/tests/intel/kms_busy.c
> @@ -35,6 +35,7 @@
>  
>  #include "i915/gem.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  
>  /**
> diff --git a/tests/intel/kms_ccs.c b/tests/intel/kms_ccs.c
> index 9740fe1ae..9d0654060 100644
> --- a/tests/intel/kms_ccs.c
> +++ b/tests/intel/kms_ccs.c
> @@ -35,6 +35,7 @@
>  
>  #include "igt.h"
>  #include "igt_halffloat.h"
> +#include "igt_macros.h"
>  
>  #include "i915/gem_create.h"
>  #include "intel_pat.h"
> diff --git a/tests/intel/kms_color_pipeline.c b/tests/intel/kms_color_pipeline.c
> index 41a0e244a..ab627790e 100644
> --- a/tests/intel/kms_color_pipeline.c
> +++ b/tests/intel/kms_color_pipeline.c
> @@ -11,6 +11,7 @@
>   * Mega feature: Color Management
>   */
>  
> +#include "igt_macros.h"
>  #include "kms_color_helper.h"
>  #include "kms_colorop_helper.h"
>  
> diff --git a/tests/intel/kms_dp_link_training.c b/tests/intel/kms_dp_link_training.c
> index c1f5d45df..9b52dabd2 100644
> --- a/tests/intel/kms_dp_link_training.c
> +++ b/tests/intel/kms_dp_link_training.c
> @@ -61,6 +61,7 @@
>  #include "igt.h"
>  #include "igt_dp.h"
>  #include "igt_kms.h"
> +#include "igt_macros.h"
>  #include "intel/kms_joiner_helper.h"
>  #include "intel/kms_mst_helper.h"
>  
> diff --git a/tests/intel/kms_draw_crc.c b/tests/intel/kms_draw_crc.c
> index 9f7f21387..7baab4b22 100644
> --- a/tests/intel/kms_draw_crc.c
> +++ b/tests/intel/kms_draw_crc.c
> @@ -33,6 +33,7 @@
>  #include "i915/gem.h"
>  #include "igt.h"
>  #include "igt_halffloat.h"
> +#include "igt_macros.h"
>  
>  /**
>   * SUBTEST: fill-fb
> diff --git a/tests/intel/kms_dsc.c b/tests/intel/kms_dsc.c
> index a9e4d976b..f5bc8c3f6 100644
> --- a/tests/intel/kms_dsc.c
> +++ b/tests/intel/kms_dsc.c
> @@ -38,6 +38,7 @@
>   * Mega feature: VDSC
>   */
>  
> +#include "igt_macros.h"
>  #include "kms_dsc_helper.h"
>  
>  /**
> diff --git a/tests/intel/kms_fbc_dirty_rect.c b/tests/intel/kms_fbc_dirty_rect.c
> index f025a57ae..b594182ea 100644
> --- a/tests/intel/kms_fbc_dirty_rect.c
> +++ b/tests/intel/kms_fbc_dirty_rect.c
> @@ -14,6 +14,7 @@
>  #include <sys/types.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  
>  #include "igt_sysfs.h"
>  #include "i915/gem.h"
> diff --git a/tests/intel/kms_fence_pin_leak.c b/tests/intel/kms_fence_pin_leak.c
> index aad6550f7..ee8e1f006 100644
> --- a/tests/intel/kms_fence_pin_leak.c
> +++ b/tests/intel/kms_fence_pin_leak.c
> @@ -38,6 +38,7 @@
>  
>  #include "i915/gem.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  
>  /**
>   * SUBTEST:
> diff --git a/tests/intel/kms_flip_scaled_crc.c b/tests/intel/kms_flip_scaled_crc.c
> index a25781fb2..f03cbfd8f 100644
> --- a/tests/intel/kms_flip_scaled_crc.c
> +++ b/tests/intel/kms_flip_scaled_crc.c
> @@ -31,6 +31,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  
>  /**
>   * SUBTEST: flip-64bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling
> diff --git a/tests/intel/kms_hdmi_audio_bw.c b/tests/intel/kms_hdmi_audio_bw.c
> index eb34acd04..867fe951a 100644
> --- a/tests/intel/kms_hdmi_audio_bw.c
> +++ b/tests/intel/kms_hdmi_audio_bw.c
> @@ -15,6 +15,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include <math.h>
>  #include <string.h>
> diff --git a/tests/intel/kms_pm_backlight.c b/tests/intel/kms_pm_backlight.c
> index 58c0b4427..7c6a32c37 100644
> --- a/tests/intel/kms_pm_backlight.c
> +++ b/tests/intel/kms_pm_backlight.c
> @@ -46,6 +46,7 @@
>  #include "igt.h"
>  #include "igt_device.h"
>  #include "igt_device_scan.h"
> +#include "igt_macros.h"
>  
>  /**
>   * SUBTEST: bad-brightness
> diff --git a/tests/intel/kms_pm_dc.c b/tests/intel/kms_pm_dc.c
> index 88e47c32a..bc381056d 100644
> --- a/tests/intel/kms_pm_dc.c
> +++ b/tests/intel/kms_pm_dc.c
> @@ -39,6 +39,7 @@
>  
>  #include "igt.h"
>  #include "igt_kmod.h"
> +#include "igt_macros.h"
>  #include "igt_psr.h"
>  #include "igt_sysfs.h"
>  #include "igt_device.h"
> diff --git a/tests/intel/kms_pm_rpm.c b/tests/intel/kms_pm_rpm.c
> index 60d0b2792..ad8fc0c7b 100644
> --- a/tests/intel/kms_pm_rpm.c
> +++ b/tests/intel/kms_pm_rpm.c
> @@ -35,6 +35,7 @@
>  #include "igt_device.h"
>  #include "igt_edid.h"
>  #include "igt_kmod.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "intel_blt.h"
>  #include "intel_common.h"
> diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c
> index c8e3ed2e7..13623af20 100644
> --- a/tests/intel/kms_psr.c
> +++ b/tests/intel/kms_psr.c
> @@ -32,6 +32,7 @@
>  
>  #include "i915/intel_fbc.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "igt_psr.h"
>  #include "intel_mocs.h"
> diff --git a/tests/intel/kms_psr2_sf.c b/tests/intel/kms_psr2_sf.c
> index fa7090ce8..e520da25c 100644
> --- a/tests/intel/kms_psr2_sf.c
> +++ b/tests/intel/kms_psr2_sf.c
> @@ -32,6 +32,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "igt_psr.h"
>  #include "kms_dsc_helper.h"
> diff --git a/tests/intel/kms_psr_stress_test.c b/tests/intel/kms_psr_stress_test.c
> index 0c9f0a0ef..01f2be5e6 100644
> --- a/tests/intel/kms_psr_stress_test.c
> +++ b/tests/intel/kms_psr_stress_test.c
> @@ -10,6 +10,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "igt_psr.h"
>  #include <errno.h>
> diff --git a/tests/intel/kms_sharpness_filter.c b/tests/intel/kms_sharpness_filter.c
> index a8578cf4f..70da27c00 100644
> --- a/tests/intel/kms_sharpness_filter.c
> +++ b/tests/intel/kms_sharpness_filter.c
> @@ -13,6 +13,7 @@
>  
>  #include "igt.h"
>  #include "igt_kms.h"
> +#include "igt_macros.h"
>  
>  /**
>   * SUBTEST: filter-basic
> diff --git a/tests/intel/perf.c b/tests/intel/perf.c
> index b6b2cce50..0291a3441 100644
> --- a/tests/intel/perf.c
> +++ b/tests/intel/perf.c
> @@ -42,6 +42,7 @@
>  #include "i915/gem_engine_topology.h"
>  #include "i915/perf.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_perf.h"
>  #include "igt_sysfs.h"
>  #include "drm.h"
> diff --git a/tests/intel/perf_pmu.c b/tests/intel/perf_pmu.c
> index 3a7f34109..06e1e27c9 100644
> --- a/tests/intel/perf_pmu.c
> +++ b/tests/intel/perf_pmu.c
> @@ -44,6 +44,7 @@
>  #include "igt_core.h"
>  #include "igt_device.h"
>  #include "igt_kmod.h"
> +#include "igt_macros.h"
>  #include "igt_perf.h"
>  #include "igt_sysfs.h"
>  #include "igt_pm.h"
> diff --git a/tests/intel/prime_mmap.c b/tests/intel/prime_mmap.c
> index fcce9597b..3cd727ed7 100644
> --- a/tests/intel/prime_mmap.c
> +++ b/tests/intel/prime_mmap.c
> @@ -48,6 +48,7 @@
>  #include "i915/gem_create.h"
>  #include "i915/gem_mman.h"
>  #include "igt_debugfs.h"
> +#include "igt_macros.h"
>  #include "ioctl_wrappers.h"
>  #include "i915/intel_memory_region.h"
>  /**
> diff --git a/tests/intel/prime_self_import.c b/tests/intel/prime_self_import.c
> index ef01ff713..ea32fb215 100644
> --- a/tests/intel/prime_self_import.c
> +++ b/tests/intel/prime_self_import.c
> @@ -32,6 +32,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <unistd.h>
>  #include <stdlib.h>
>  #include <stdio.h>
> diff --git a/tests/intel/sysfs_heartbeat_interval.c b/tests/intel/sysfs_heartbeat_interval.c
> index 97d4c3279..40c85958c 100644
> --- a/tests/intel/sysfs_heartbeat_interval.c
> +++ b/tests/intel/sysfs_heartbeat_interval.c
> @@ -31,6 +31,7 @@
>  #include <sys/wait.h>
>  #include <unistd.h>
>  
> +#include "igt_macros.h"
>  #include "igt_params.h"
>  #include "drmtest.h"
>  #include "i915/gem.h"
> diff --git a/tests/intel/sysfs_preempt_timeout.c b/tests/intel/sysfs_preempt_timeout.c
> index 1971b85c2..e2b9499e5 100644
> --- a/tests/intel/sysfs_preempt_timeout.c
> +++ b/tests/intel/sysfs_preempt_timeout.c
> @@ -30,6 +30,7 @@
>  #include <unistd.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_params.h"
>  #include "drmtest.h"
>  #include "i915/gem.h"
> diff --git a/tests/intel/sysfs_timeslice_duration.c b/tests/intel/sysfs_timeslice_duration.c
> index f10a86777..0cb8d7a93 100644
> --- a/tests/intel/sysfs_timeslice_duration.c
> +++ b/tests/intel/sysfs_timeslice_duration.c
> @@ -30,6 +30,7 @@
>  #include <unistd.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_params.h"
>  #include "drmtest.h"
>  #include "i915/gem.h"
> diff --git a/tests/intel/xe_compute.c b/tests/intel/xe_compute.c
> index ee376fd88..2729f3d49 100644
> --- a/tests/intel/xe_compute.c
> +++ b/tests/intel/xe_compute.c
> @@ -14,6 +14,7 @@
>  #include <string.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "intel_compute.h"
>  #include "xe/xe_ioctl.h"
> diff --git a/tests/intel/xe_configfs.c b/tests/intel/xe_configfs.c
> index 3ebd8fc07..fc691276c 100644
> --- a/tests/intel/xe_configfs.c
> +++ b/tests/intel/xe_configfs.c
> @@ -9,6 +9,7 @@
>  #include "igt_device.h"
>  #include "igt_fs.h"
>  #include "igt_kmod.h"
> +#include "igt_macros.h"
>  #include "igt_sriov_device.h"
>  #include "igt_sysfs.h"
>  #include "xe/xe_query.h"
> diff --git a/tests/intel/xe_copy_basic.c b/tests/intel/xe_copy_basic.c
> index 55081f938..a15f603ed 100644
> --- a/tests/intel/xe_copy_basic.c
> +++ b/tests/intel/xe_copy_basic.c
> @@ -7,6 +7,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "intel_blt.h"
>  #include "lib/intel_cmds_info.h"
> diff --git a/tests/intel/xe_create.c b/tests/intel/xe_create.c
> index fd1993b21..b8ff65a1b 100644
> --- a/tests/intel/xe_create.c
> +++ b/tests/intel/xe_create.c
> @@ -13,6 +13,7 @@
>  #include <string.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_syncobj.h"
>  #include "xe_drm.h"
>  #include "xe/xe_ioctl.h"
> diff --git a/tests/intel/xe_debugfs.c b/tests/intel/xe_debugfs.c
> index 6b2cf2f37..4d703e3c5 100644
> --- a/tests/intel/xe_debugfs.c
> +++ b/tests/intel/xe_debugfs.c
> @@ -9,6 +9,7 @@
>  #include "igt.h"
>  #include "igt_debugfs.h"
>  #include "igt_dir.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "xe/xe_query.h"
>  
> diff --git a/tests/intel/xe_dma_buf_sync.c b/tests/intel/xe_dma_buf_sync.c
> index 7291f1767..d10062007 100644
> --- a/tests/intel/xe_dma_buf_sync.c
> +++ b/tests/intel/xe_dma_buf_sync.c
> @@ -12,6 +12,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
>  #include "xe_drm.h"
> diff --git a/tests/intel/xe_drm_fdinfo.c b/tests/intel/xe_drm_fdinfo.c
> index 8449a4f17..ad74ff05a 100644
> --- a/tests/intel/xe_drm_fdinfo.c
> +++ b/tests/intel/xe_drm_fdinfo.c
> @@ -9,6 +9,7 @@
>  #include "igt_core.h"
>  #include "igt_device.h"
>  #include "igt_drm_fdinfo.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  
>  #include "xe_drm.h"
> diff --git a/tests/intel/xe_err_injection.c b/tests/intel/xe_err_injection.c
> index 78974ee3c..5b90e9c07 100644
> --- a/tests/intel/xe_err_injection.c
> +++ b/tests/intel/xe_err_injection.c
> @@ -20,6 +20,7 @@
>  #include <unistd.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_drm_ras_nl.h"
>  #include "lib/intel_chipset.h"
>  #include "lib/intel_reg.h"
> diff --git a/tests/intel/xe_eu_stall.c b/tests/intel/xe_eu_stall.c
> index 1ff25fa45..459b6c634 100644
> --- a/tests/intel/xe_eu_stall.c
> +++ b/tests/intel/xe_eu_stall.c
> @@ -44,6 +44,7 @@
>  
>  #include "igt.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "xe_drm.h"
>  #include "xe/xe_ioctl.h"
>  #include "xe/xe_query.h"
> diff --git a/tests/intel/xe_evict.c b/tests/intel/xe_evict.c
> index 203c26b5f..4e35d022b 100644
> --- a/tests/intel/xe_evict.c
> +++ b/tests/intel/xe_evict.c
> @@ -13,6 +13,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
> diff --git a/tests/intel/xe_exec_atomic.c b/tests/intel/xe_exec_atomic.c
> index f138a510e..2b74972f1 100644
> --- a/tests/intel/xe_exec_atomic.c
> +++ b/tests/intel/xe_exec_atomic.c
> @@ -7,6 +7,7 @@
>  */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "xe/xe_ioctl.h"
>  #include "xe/xe_query.h"
> diff --git a/tests/intel/xe_exec_balancer.c b/tests/intel/xe_exec_balancer.c
> index 4aaef7666..db5cb304e 100644
> --- a/tests/intel/xe_exec_balancer.c
> +++ b/tests/intel/xe_exec_balancer.c
> @@ -15,6 +15,7 @@
>  #include <fcntl.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
>  #include "xe_drm.h"
> diff --git a/tests/intel/xe_exec_basic.c b/tests/intel/xe_exec_basic.c
> index 5335bffc4..3e485eac4 100644
> --- a/tests/intel/xe_exec_basic.c
> +++ b/tests/intel/xe_exec_basic.c
> @@ -12,6 +12,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_multigpu.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
> diff --git a/tests/intel/xe_exec_compute_mode.c b/tests/intel/xe_exec_compute_mode.c
> index 438ea163f..c0a0513bc 100644
> --- a/tests/intel/xe_exec_compute_mode.c
> +++ b/tests/intel/xe_exec_compute_mode.c
> @@ -14,6 +14,7 @@
>  #include <fcntl.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
>  #include <sys/ioctl.h>
> diff --git a/tests/intel/xe_exec_fault_mode.c b/tests/intel/xe_exec_fault_mode.c
> index b01dd282c..035be39f4 100644
> --- a/tests/intel/xe_exec_fault_mode.c
> +++ b/tests/intel/xe_exec_fault_mode.c
> @@ -15,6 +15,7 @@
>  #include <fcntl.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
>  #include "xe_drm.h"
> diff --git a/tests/intel/xe_exec_mix_modes.c b/tests/intel/xe_exec_mix_modes.c
> index e1d649a6c..6b6f7b7f0 100644
> --- a/tests/intel/xe_exec_mix_modes.c
> +++ b/tests/intel/xe_exec_mix_modes.c
> @@ -15,6 +15,7 @@
>  #include <fcntl.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
>  #include "xe_drm.h"
> diff --git a/tests/intel/xe_exec_multi_queue.c b/tests/intel/xe_exec_multi_queue.c
> index a3aa21c88..0b0420853 100644
> --- a/tests/intel/xe_exec_multi_queue.c
> +++ b/tests/intel/xe_exec_multi_queue.c
> @@ -12,6 +12,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "xe_drm.h"
>  #include "igt_core.h"
>  #include "igt_sysfs.h"
> diff --git a/tests/intel/xe_exec_reset.c b/tests/intel/xe_exec_reset.c
> index 2dda4a907..7adb9844d 100644
> --- a/tests/intel/xe_exec_reset.c
> +++ b/tests/intel/xe_exec_reset.c
> @@ -17,6 +17,7 @@
>  #include "igt.h"
>  #include "igt_device.h"
>  #include "igt_kmod.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
> diff --git a/tests/intel/xe_exec_store.c b/tests/intel/xe_exec_store.c
> index b9753dc22..099cddcac 100644
> --- a/tests/intel/xe_exec_store.c
> +++ b/tests/intel/xe_exec_store.c
> @@ -7,6 +7,7 @@
>  */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "xe/xe_ioctl.h"
>  #include "xe/xe_query.h"
> diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
> index 55e06aa2a..eccc7d9fb 100644
> --- a/tests/intel/xe_exec_system_allocator.c
> +++ b/tests/intel/xe_exec_system_allocator.c
> @@ -17,6 +17,7 @@
>  #include <time.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "intel_pat.h"
>  #include "lib/igt_syncobj.h"
> diff --git a/tests/intel/xe_exec_threads.c b/tests/intel/xe_exec_threads.c
> index 5f3da6b2c..c3daefdce 100644
> --- a/tests/intel/xe_exec_threads.c
> +++ b/tests/intel/xe_exec_threads.c
> @@ -20,6 +20,7 @@
>  #include <sys/wait.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/igt_thread.h"
>  #include "lib/intel_reg.h"
> diff --git a/tests/intel/xe_live_ktest.c b/tests/intel/xe_live_ktest.c
> index b6dcb29d4..91eae40a8 100644
> --- a/tests/intel/xe_live_ktest.c
> +++ b/tests/intel/xe_live_ktest.c
> @@ -1,5 +1,6 @@
>  #include "igt.h"
>  #include "igt_kmod.h"
> +#include "igt_macros.h"
>  
>  /**
>   * TEST: Xe driver live kunit tests
> diff --git a/tests/intel/xe_madvise.c b/tests/intel/xe_madvise.c
> index 383115a74..5994ad95d 100644
> --- a/tests/intel/xe_madvise.c
> +++ b/tests/intel/xe_madvise.c
> @@ -12,6 +12,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "xe_drm.h"
>  
>  #include "intel_gpu_commands.h"
> diff --git a/tests/intel/xe_multigpu_svm.c b/tests/intel/xe_multigpu_svm.c
> index e04e9692e..30c2bbdfc 100644
> --- a/tests/intel/xe_multigpu_svm.c
> +++ b/tests/intel/xe_multigpu_svm.c
> @@ -8,6 +8,7 @@
>  
>  #include "drmtest.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_multigpu.h"
>  
>  #include "intel_blt.h"
> diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
> index 240992df3..cb577b1b3 100644
> --- a/tests/intel/xe_oa.c
> +++ b/tests/intel/xe_oa.c
> @@ -23,6 +23,7 @@
>  #include "drm.h"
>  #include "igt.h"
>  #include "igt_device.h"
> +#include "igt_macros.h"
>  #include "igt_pci.h"
>  #include "igt_syncobj.h"
>  #include "igt_sysfs.h"
> diff --git a/tests/intel/xe_page_reclaim.c b/tests/intel/xe_page_reclaim.c
> index 3bd44285c..81608606b 100644
> --- a/tests/intel/xe_page_reclaim.c
> +++ b/tests/intel/xe_page_reclaim.c
> @@ -6,6 +6,7 @@
>  #include <fcntl.h>
>  #include <linux_scaffold.h>
>  
> +#include "igt_macros.h"
>  #include "igt_syncobj.h"
>  #include "intel_pat.h"
>  #include "ioctl_wrappers.h"
> diff --git a/tests/intel/xe_pat.c b/tests/intel/xe_pat.c
> index d81f3b3f5..fb903ae04 100644
> --- a/tests/intel/xe_pat.c
> +++ b/tests/intel/xe_pat.c
> @@ -18,6 +18,7 @@
>  #include "igt_device.h"
>  #include "igt_fs.h"
>  #include "igt_kmod.h"
> +#include "igt_macros.h"
>  #include "igt_map.h"
>  #include "igt_sriov_device.h"
>  #include "igt_syncobj.h"
> diff --git a/tests/intel/xe_peer2peer.c b/tests/intel/xe_peer2peer.c
> index cb9ef740c..45d6e3422 100644
> --- a/tests/intel/xe_peer2peer.c
> +++ b/tests/intel/xe_peer2peer.c
> @@ -6,6 +6,7 @@
>  #include "drm.h"
>  #include "igt.h"
>  #include "igt_device.h"
> +#include "igt_macros.h"
>  #include "intel_blt.h"
>  #include "intel_mocs.h"
>  #include "lib/igt_sysfs.h"
> diff --git a/tests/intel/xe_pm.c b/tests/intel/xe_pm.c
> index 543f46f5b..af372a566 100644
> --- a/tests/intel/xe_pm.c
> +++ b/tests/intel/xe_pm.c
> @@ -21,6 +21,7 @@
>  #include <linux/i2c.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_device.h"
>  #include "lib/igt_kmod.h"
>  #include "lib/igt_pm.h"
> diff --git a/tests/intel/xe_pm_residency.c b/tests/intel/xe_pm_residency.c
> index 3f97e882d..d006a3db4 100644
> --- a/tests/intel/xe_pm_residency.c
> +++ b/tests/intel/xe_pm_residency.c
> @@ -17,6 +17,7 @@
>  
>  #include "igt.h"
>  #include "igt_device.h"
> +#include "igt_macros.h"
>  #include "igt_power.h"
>  #include "igt_sysfs.h"
>  
> diff --git a/tests/intel/xe_pmt.c b/tests/intel/xe_pmt.c
> index 90c607971..f6b784a2c 100644
> --- a/tests/intel/xe_pmt.c
> +++ b/tests/intel/xe_pmt.c
> @@ -11,6 +11,7 @@
>  #include <linux/limits.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "linux_scaffold.h"
>  #include "xe_drm.h"
> diff --git a/tests/intel/xe_pmu.c b/tests/intel/xe_pmu.c
> index 31b5cbafe..b51f15f3f 100644
> --- a/tests/intel/xe_pmu.c
> +++ b/tests/intel/xe_pmu.c
> @@ -95,6 +95,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_perf.h"
>  #include "igt_sriov_device.h"
>  #include "igt_sysfs.h"
> diff --git a/tests/intel/xe_prime_self_import.c b/tests/intel/xe_prime_self_import.c
> index 564930486..cf8cdc709 100644
> --- a/tests/intel/xe_prime_self_import.c
> +++ b/tests/intel/xe_prime_self_import.c
> @@ -39,6 +39,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <unistd.h>
>  #include <stdlib.h>
>  #include <stdio.h>
> diff --git a/tests/intel/xe_query.c b/tests/intel/xe_query.c
> index b6db50b20..09b7a4b3f 100644
> --- a/tests/intel/xe_query.c
> +++ b/tests/intel/xe_query.c
> @@ -15,6 +15,7 @@
>  #include <string.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "linux_scaffold.h"
>  #include "xe_drm.h"
>  #include "xe/xe_ioctl.h"
> diff --git a/tests/intel/xe_ras.c b/tests/intel/xe_ras.c
> index c98a10f00..05e543634 100644
> --- a/tests/intel/xe_ras.c
> +++ b/tests/intel/xe_ras.c
> @@ -8,6 +8,7 @@
>  #include <unistd.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  
>  /**
> diff --git a/tests/intel/xe_spin_batch.c b/tests/intel/xe_spin_batch.c
> index 08f628b3b..13f3d1aa6 100644
> --- a/tests/intel/xe_spin_batch.c
> +++ b/tests/intel/xe_spin_batch.c
> @@ -1,4 +1,5 @@
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_syncobj.h"
>  #include "lib/intel_mocs.h"
>  #include "lib/intel_pat.h"
> diff --git a/tests/intel/xe_sriov_mmio_regs.c b/tests/intel/xe_sriov_mmio_regs.c
> index 1e7c9ff61..a739e1b6e 100644
> --- a/tests/intel/xe_sriov_mmio_regs.c
> +++ b/tests/intel/xe_sriov_mmio_regs.c
> @@ -3,6 +3,7 @@
>   * Copyright(c) 2026 Intel Corporation. All rights reserved.
>   */
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include "igt_sriov_device.h"
>  #include "intel_chipset.h"
>  #include "xe/xe_mmio.h"
> diff --git a/tests/intel/xe_sriov_scheduling.c b/tests/intel/xe_sriov_scheduling.c
> index e1ef2208e..4baa2a692 100644
> --- a/tests/intel/xe_sriov_scheduling.c
> +++ b/tests/intel/xe_sriov_scheduling.c
> @@ -3,6 +3,7 @@
>   * Copyright © 2025 Intel Corporation
>   */
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_perf.h"
>  #include "igt_sriov_device.h"
>  #include "igt_syncobj.h"
> diff --git a/tests/intel/xe_sysfs_preempt_timeout.c b/tests/intel/xe_sysfs_preempt_timeout.c
> index 9ddedf98f..d8d297803 100644
> --- a/tests/intel/xe_sysfs_preempt_timeout.c
> +++ b/tests/intel/xe_sysfs_preempt_timeout.c
> @@ -24,6 +24,7 @@
>  #include <fcntl.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_syncobj.h"
>  #include "igt_sysfs.h"
>  #include "xe/xe_ioctl.h"
> diff --git a/tests/intel/xe_sysfs_timeslice_duration.c b/tests/intel/xe_sysfs_timeslice_duration.c
> index 6aad2902b..661b4b747 100644
> --- a/tests/intel/xe_sysfs_timeslice_duration.c
> +++ b/tests/intel/xe_sysfs_timeslice_duration.c
> @@ -24,6 +24,7 @@
>  #include <fcntl.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_syncobj.h"
>  #include "igt_sysfs.h"
>  #include "xe/xe_ioctl.h"
> diff --git a/tests/intel/xe_tlb.c b/tests/intel/xe_tlb.c
> index b322096d5..f9419b837 100644
> --- a/tests/intel/xe_tlb.c
> +++ b/tests/intel/xe_tlb.c
> @@ -6,6 +6,7 @@
>  *    Sai Gowtham Ch <sai.gowtham.ch@intel.com>
>  */
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "xe/xe_gt.c"
>  #include "xe/xe_ioctl.h"
> diff --git a/tests/intel/xe_vm.c b/tests/intel/xe_vm.c
> index 7c868db30..969d3a2ee 100644
> --- a/tests/intel/xe_vm.c
> +++ b/tests/intel/xe_vm.c
> @@ -11,6 +11,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "intel_pat.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
> diff --git a/tests/intel/xe_waitfence.c b/tests/intel/xe_waitfence.c
> index 91172eea7..5ce77c70a 100644
> --- a/tests/intel/xe_waitfence.c
> +++ b/tests/intel/xe_waitfence.c
> @@ -4,6 +4,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "lib/igt_syncobj.h"
>  #include "lib/intel_reg.h"
>  #include "xe_drm.h"
> diff --git a/tests/intel/xe_wedged.c b/tests/intel/xe_wedged.c
> index 07e04927b..0ce0beeca 100644
> --- a/tests/intel/xe_wedged.c
> +++ b/tests/intel/xe_wedged.c
> @@ -20,6 +20,7 @@
>  #include "igt.h"
>  #include "igt_device.h"
>  #include "igt_kmod.h"
> +#include "igt_macros.h"
>  #include "igt_sriov_device.h"
>  #include "igt_syncobj.h"
>  #include "igt_sysfs.h"
> diff --git a/tests/kms_addfb_basic.c b/tests/kms_addfb_basic.c
> index c8889c53c..bf8053ece 100644
> --- a/tests/kms_addfb_basic.c
> +++ b/tests/kms_addfb_basic.c
> @@ -34,6 +34,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <unistd.h>
>  #include <stdlib.h>
>  #include <stdio.h>
> diff --git a/tests/kms_atomic.c b/tests/kms_atomic.c
> index 20bb80182..6ed9d00a5 100644
> --- a/tests/kms_atomic.c
> +++ b/tests/kms_atomic.c
> @@ -44,6 +44,7 @@
>  #include <xf86drmMode.h>
>  #include <cairo.h>
>  #include "drm.h"
> +#include "igt_macros.h"
>  #include "ioctl_wrappers.h"
>  #include "drmtest.h"
>  #include "igt.h"
> diff --git a/tests/kms_atomic_transition.c b/tests/kms_atomic_transition.c
> index a05a98575..8efd1a571 100644
> --- a/tests/kms_atomic_transition.c
> +++ b/tests/kms_atomic_transition.c
> @@ -32,6 +32,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_rand.h"
>  #include "drmtest.h"
>  #include "sw_sync.h"
> diff --git a/tests/kms_bw.c b/tests/kms_bw.c
> index a56b4ee61..723af475f 100644
> --- a/tests/kms_bw.c
> +++ b/tests/kms_bw.c
> @@ -31,6 +31,7 @@
>  #include "drm_mode.h"
>  #include "igt.h"
>  #include "drm.h"
> +#include "igt_macros.h"
>  #include <stdio.h>
>  #include <xf86drmMode.h>
>  
> diff --git a/tests/kms_color.c b/tests/kms_color.c
> index c6401d38c..bd0ee371c 100644
> --- a/tests/kms_color.c
> +++ b/tests/kms_color.c
> @@ -30,6 +30,7 @@
>   * Mega feature: Color Management
>   */
>  
> +#include "igt_macros.h"
>  #include "kms_color_helper.h"
>  
>  /**
> diff --git a/tests/kms_color_helper.c b/tests/kms_color_helper.c
> index a50ac3a37..6329e0dec 100644
> --- a/tests/kms_color_helper.c
> +++ b/tests/kms_color_helper.c
> @@ -22,6 +22,7 @@
>   *
>   */
>  
> +#include "igt_macros.h"
>  #include "kms_color_helper.h"
>  
>  bool crtc_output_combo_valid(data_t *data, igt_crtc_t *crtc)
> diff --git a/tests/kms_colorop.c b/tests/kms_colorop.c
> index f69285fef..c640a75b6 100644
> --- a/tests/kms_colorop.c
> +++ b/tests/kms_colorop.c
> @@ -3,6 +3,7 @@
>   * Copyright 2025 Advanced Micro Devices, Inc.
>   */
>  
> +#include "igt_macros.h"
>  #include "sw_sync.h"
>  #include "kms_colorop_helper.h"
>  
> diff --git a/tests/kms_content_protection.c b/tests/kms_content_protection.c
> index d931ce768..66236b2ab 100644
> --- a/tests/kms_content_protection.c
> +++ b/tests/kms_content_protection.c
> @@ -37,6 +37,7 @@
>  #include <libudev.h>
>  #include "igt.h"
>  #include "igt_edid.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include "igt_kms.h"
>  #include "igt_kmod.h"
> diff --git a/tests/kms_cursor_crc.c b/tests/kms_cursor_crc.c
> index a060f8e24..d9d9243c6 100644
> --- a/tests/kms_cursor_crc.c
> +++ b/tests/kms_cursor_crc.c
> @@ -38,6 +38,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <errno.h>
>  #include <limits.h>
>  #include <stdbool.h>
> diff --git a/tests/kms_cursor_edge_walk.c b/tests/kms_cursor_edge_walk.c
> index 7b6bee67e..b625cb367 100644
> --- a/tests/kms_cursor_edge_walk.c
> +++ b/tests/kms_cursor_edge_walk.c
> @@ -31,6 +31,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <errno.h>
>  #include <limits.h>
>  #include <stdbool.h>
> diff --git a/tests/kms_cursor_legacy.c b/tests/kms_cursor_legacy.c
> index 62339855e..d6d6491df 100644
> --- a/tests/kms_cursor_legacy.c
> +++ b/tests/kms_cursor_legacy.c
> @@ -36,6 +36,7 @@
>  #include "i915/gem.h"
>  #include "igt.h"
>  #include "igt_amd.h"
> +#include "igt_macros.h"
>  #include "igt_psr.h"
>  #include "igt_rand.h"
>  #include "igt_stats.h"
> diff --git a/tests/kms_dither.c b/tests/kms_dither.c
> index 236e5c7c0..d84865bf5 100644
> --- a/tests/kms_dither.c
> +++ b/tests/kms_dither.c
> @@ -34,6 +34,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <fcntl.h>
>  #include <termios.h>
>  #include <unistd.h>
> diff --git a/tests/kms_force_connector_basic.c b/tests/kms_force_connector_basic.c
> index dac507da9..18c1c1226 100644
> --- a/tests/kms_force_connector_basic.c
> +++ b/tests/kms_force_connector_basic.c
> @@ -31,6 +31,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  
>  /**
>   * SUBTEST: force-load-detect
> diff --git a/tests/kms_getfb.c b/tests/kms_getfb.c
> index 972a38d7d..bded2436c 100644
> --- a/tests/kms_getfb.c
> +++ b/tests/kms_getfb.c
> @@ -36,6 +36,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <unistd.h>
>  #include <stdlib.h>
>  #include <stdio.h>
> diff --git a/tests/kms_hdr.c b/tests/kms_hdr.c
> index e273c6932..2f68e8b22 100644
> --- a/tests/kms_hdr.c
> +++ b/tests/kms_hdr.c
> @@ -29,6 +29,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <ctype.h>
>  #include <errno.h>
>  #include <fcntl.h>
> diff --git a/tests/kms_invalid_mode.c b/tests/kms_invalid_mode.c
> index 5f4bcdaef..f1be8f6e9 100644
> --- a/tests/kms_invalid_mode.c
> +++ b/tests/kms_invalid_mode.c
> @@ -32,6 +32,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "xe/xe_query.h"
>  #include <limits.h>
>  #include <stdbool.h>
> diff --git a/tests/kms_pipe_crc_basic.c b/tests/kms_pipe_crc_basic.c
> index f1f89f11f..3f48dd8ae 100644
> --- a/tests/kms_pipe_crc_basic.c
> +++ b/tests/kms_pipe_crc_basic.c
> @@ -31,6 +31,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include <errno.h>
>  #include <stdbool.h>
> diff --git a/tests/kms_plane.c b/tests/kms_plane.c
> index 388b869ea..32aad8bb7 100644
> --- a/tests/kms_plane.c
> +++ b/tests/kms_plane.c
> @@ -33,6 +33,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_vec.h"
>  #include <errno.h>
>  #include <stdbool.h>
> diff --git a/tests/kms_plane_alpha_blend.c b/tests/kms_plane_alpha_blend.c
> index 3a2649833..8e9667a1a 100644
> --- a/tests/kms_plane_alpha_blend.c
> +++ b/tests/kms_plane_alpha_blend.c
> @@ -33,6 +33,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  
>  /**
>   * SUBTEST: alpha-%s
> diff --git a/tests/kms_plane_cursor.c b/tests/kms_plane_cursor.c
> index 4b69f1a17..f2923bf62 100644
> --- a/tests/kms_plane_cursor.c
> +++ b/tests/kms_plane_cursor.c
> @@ -29,6 +29,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  
>  /**
>   * SUBTEST: overlay
> diff --git a/tests/kms_plane_lowres.c b/tests/kms_plane_lowres.c
> index 24cab295e..03a47a64f 100644
> --- a/tests/kms_plane_lowres.c
> +++ b/tests/kms_plane_lowres.c
> @@ -33,6 +33,7 @@
>  
>  #include "igt.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include <errno.h>
>  #include <stdbool.h>
>  #include <stdio.h>
> diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c
> index 15497d03e..3162c2eb9 100644
> --- a/tests/kms_plane_multiple.c
> +++ b/tests/kms_plane_multiple.c
> @@ -32,6 +32,7 @@
>  
>  #include "igt.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include <errno.h>
>  #include <stdbool.h>
>  #include <stdio.h>
> diff --git a/tests/kms_plane_scaling.c b/tests/kms_plane_scaling.c
> index a698f4fa8..d4f2ab348 100644
> --- a/tests/kms_plane_scaling.c
> +++ b/tests/kms_plane_scaling.c
> @@ -31,6 +31,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_vec.h"
>  #include <ctype.h>
>  #include <math.h>
> diff --git a/tests/kms_prime.c b/tests/kms_prime.c
> index bb85b2e2e..207048c09 100644
> --- a/tests/kms_prime.c
> +++ b/tests/kms_prime.c
> @@ -38,6 +38,7 @@
>  #include "igt.h"
>  #include "igt_device.h"
>  #include "igt_debugfs.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  
>  #include "lib/intel_blt.h"
> diff --git a/tests/kms_prop_blob.c b/tests/kms_prop_blob.c
> index 83c396936..17e26d7f3 100644
> --- a/tests/kms_prop_blob.c
> +++ b/tests/kms_prop_blob.c
> @@ -34,6 +34,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <errno.h>
>  #include <stdbool.h>
>  #include <stdio.h>
> diff --git a/tests/kms_properties.c b/tests/kms_properties.c
> index 843fe7b29..c1b94ffa2 100644
> --- a/tests/kms_properties.c
> +++ b/tests/kms_properties.c
> @@ -31,6 +31,7 @@
>  
>  #include "igt.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include <errno.h>
>  #include <stdbool.h>
>  #include <stdio.h>
> diff --git a/tests/kms_rmfb.c b/tests/kms_rmfb.c
> index 80bd51bcb..126ff0f6f 100644
> --- a/tests/kms_rmfb.c
> +++ b/tests/kms_rmfb.c
> @@ -32,6 +32,7 @@
>  
>  #include "igt.h"
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include <errno.h>
>  #include <stdbool.h>
>  #include <stdio.h>
> diff --git a/tests/kms_rotation_crc.c b/tests/kms_rotation_crc.c
> index a2c22f698..eb8a4d942 100644
> --- a/tests/kms_rotation_crc.c
> +++ b/tests/kms_rotation_crc.c
> @@ -31,6 +31,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <math.h>
>  
>  /**
> diff --git a/tests/kms_setmode.c b/tests/kms_setmode.c
> index 702261581..74e9c5074 100644
> --- a/tests/kms_setmode.c
> +++ b/tests/kms_setmode.c
> @@ -31,6 +31,7 @@
>   */
>  
>  #include "config.h"
> +#include "igt_macros.h"
>  
>  #include "igt.h"
>  #include <cairo.h>
> diff --git a/tests/kms_tiled_display.c b/tests/kms_tiled_display.c
> index 7c1074709..0fd3e76fa 100644
> --- a/tests/kms_tiled_display.c
> +++ b/tests/kms_tiled_display.c
> @@ -45,6 +45,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "poll.h"
>  #include "drm_mode.h"
>  #include "drm_fourcc.h"
> diff --git a/tests/kms_universal_plane.c b/tests/kms_universal_plane.c
> index 291e4a6e3..59243582b 100644
> --- a/tests/kms_universal_plane.c
> +++ b/tests/kms_universal_plane.c
> @@ -30,6 +30,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include <errno.h>
>  #include <stdbool.h>
>  #include <stdio.h>
> diff --git a/tests/kms_vrr.c b/tests/kms_vrr.c
> index 5c8b95d1f..15336c173 100644
> --- a/tests/kms_vrr.c
> +++ b/tests/kms_vrr.c
> @@ -29,6 +29,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_pm.h"
>  #include "igt_psr.h"
>  #include "i915/intel_drrs.h"
> diff --git a/tests/kms_writeback.c b/tests/kms_writeback.c
> index 7c30e8ee3..b5e3b4975 100644
> --- a/tests/kms_writeback.c
> +++ b/tests/kms_writeback.c
> @@ -42,6 +42,7 @@
>  #include "igt.h"
>  #include "igt_core.h"
>  #include "igt_fb.h"
> +#include "igt_macros.h"
>  #include "sw_sync.h"
>  
>  /**
> diff --git a/tests/msm/msm_bo.c b/tests/msm/msm_bo.c
> index e91824aa6..fa73f49d2 100644
> --- a/tests/msm/msm_bo.c
> +++ b/tests/msm/msm_bo.c
> @@ -6,6 +6,7 @@
>  #include <errno.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_msm.h"
>  
>  IGT_TEST_DESCRIPTION("MSM buffer object management");
> diff --git a/tests/msm/msm_perfcntrs.c b/tests/msm/msm_perfcntrs.c
> index e425ee255..3af156fd5 100644
> --- a/tests/msm/msm_perfcntrs.c
> +++ b/tests/msm/msm_perfcntrs.c
> @@ -7,6 +7,7 @@
>  
>  #include "igt.h"
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "igt_msm.h"
>  #include "msm_drm.h"
>  
> diff --git a/tests/msm/msm_recovery.c b/tests/msm/msm_recovery.c
> index 21e3cb076..9eef6665c 100644
> --- a/tests/msm/msm_recovery.c
> +++ b/tests/msm/msm_recovery.c
> @@ -26,6 +26,7 @@
>  
>  #include "igt.h"
>  #include "igt_fs.h"
> +#include "igt_macros.h"
>  #include "igt_msm.h"
>  
>  static struct msm_device *dev;
> diff --git a/tests/msm/msm_shrink.c b/tests/msm/msm_shrink.c
> index 8c701c4e2..2bd3fa87d 100644
> --- a/tests/msm/msm_shrink.c
> +++ b/tests/msm/msm_shrink.c
> @@ -26,6 +26,7 @@
>  #include <sys/mman.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_msm.h"
>  #include "igt_os.h"
>  #include "igt_sysfs.h"
> diff --git a/tests/msm/msm_submit.c b/tests/msm/msm_submit.c
> index 452466e35..02c654a9b 100644
> --- a/tests/msm/msm_submit.c
> +++ b/tests/msm/msm_submit.c
> @@ -22,6 +22,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_msm.h"
>  
>  int igt_main()
> diff --git a/tests/msm/msm_submitoverhead.c b/tests/msm/msm_submitoverhead.c
> index 8a60fd92b..55a3ed33a 100644
> --- a/tests/msm/msm_submitoverhead.c
> +++ b/tests/msm/msm_submitoverhead.c
> @@ -4,6 +4,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_msm.h"
>  
>  /*
> diff --git a/tests/nouveau_crc.c b/tests/nouveau_crc.c
> index 11a491e17..38a56cd01 100644
> --- a/tests/nouveau_crc.c
> +++ b/tests/nouveau_crc.c
> @@ -24,6 +24,7 @@
>  
>  #include <fcntl.h>
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  
>  IGT_TEST_DESCRIPTION(
> diff --git a/tests/panfrost/panfrost_get_param.c b/tests/panfrost/panfrost_get_param.c
> index 8e8b19380..013401839 100644
> --- a/tests/panfrost/panfrost_get_param.c
> +++ b/tests/panfrost/panfrost_get_param.c
> @@ -23,6 +23,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_panfrost.h"
>  #include <unistd.h>
>  #include <stdlib.h>
> diff --git a/tests/prime_vgem.c b/tests/prime_vgem.c
> index ac20ee1cf..fc9fc5f94 100644
> --- a/tests/prime_vgem.c
> +++ b/tests/prime_vgem.c
> @@ -28,6 +28,7 @@
>  #include "i915/gem.h"
>  #include "i915/gem_create.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_vgem.h"
>  #include "intel_batchbuffer.h"	/* igt_blitter_copy() */
>  /**
> diff --git a/tests/syncobj_timeline.c b/tests/syncobj_timeline.c
> index ccb9e8e6f..8b4a1988e 100644
> --- a/tests/syncobj_timeline.c
> +++ b/tests/syncobj_timeline.c
> @@ -22,6 +22,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "sw_sync.h"
>  #include "igt_syncobj.h"
>  #include <unistd.h>
> diff --git a/tests/syncobj_wait.c b/tests/syncobj_wait.c
> index c65c085c6..3d1fd9d1c 100644
> --- a/tests/syncobj_wait.c
> +++ b/tests/syncobj_wait.c
> @@ -22,6 +22,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "sw_sync.h"
>  #include "igt_syncobj.h"
>  #include <unistd.h>
> diff --git a/tests/unigraf/unigraf_lt.c b/tests/unigraf/unigraf_lt.c
> index e46f4262e..028719b35 100644
> --- a/tests/unigraf/unigraf_lt.c
> +++ b/tests/unigraf/unigraf_lt.c
> @@ -19,6 +19,7 @@
>  #include "igt_dp.h"
>  #include "igt_edid.h"
>  #include "igt_kms.h"
> +#include "igt_macros.h"
>  #include "unigraf/unigraf.h"
>  
>  /**
> diff --git a/tests/v3d/v3d_get_param.c b/tests/v3d/v3d_get_param.c
> index 833ff5bf0..730742cd3 100644
> --- a/tests/v3d/v3d_get_param.c
> +++ b/tests/v3d/v3d_get_param.c
> @@ -22,6 +22,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_v3d.h"
>  
>  IGT_TEST_DESCRIPTION("Tests for the V3D's get params IOCTL");
> diff --git a/tests/v3d/v3d_job_submission.c b/tests/v3d/v3d_job_submission.c
> index 720450d03..ab17cd494 100644
> --- a/tests/v3d/v3d_job_submission.c
> +++ b/tests/v3d/v3d_job_submission.c
> @@ -4,6 +4,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_v3d.h"
>  #include "igt_syncobj.h"
>  
> diff --git a/tests/v3d/v3d_perfmon.c b/tests/v3d/v3d_perfmon.c
> index f30d4aad7..242fa243e 100644
> --- a/tests/v3d/v3d_perfmon.c
> +++ b/tests/v3d/v3d_perfmon.c
> @@ -7,6 +7,7 @@
>  #include <sys/ioctl.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_syncobj.h"
>  #include "igt_v3d.h"
>  #include "sw_sync.h"
> diff --git a/tests/v3d/v3d_submit_cl.c b/tests/v3d/v3d_submit_cl.c
> index c30fdebb7..c26187172 100644
> --- a/tests/v3d/v3d_submit_cl.c
> +++ b/tests/v3d/v3d_submit_cl.c
> @@ -4,6 +4,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_v3d.h"
>  #include "igt_syncobj.h"
>  
> diff --git a/tests/v3d/v3d_submit_csd.c b/tests/v3d/v3d_submit_csd.c
> index 4b342c79a..44417248e 100644
> --- a/tests/v3d/v3d_submit_csd.c
> +++ b/tests/v3d/v3d_submit_csd.c
> @@ -4,6 +4,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_v3d.h"
>  #include "igt_syncobj.h"
>  
> diff --git a/tests/vkms/vkms_configfs.c b/tests/vkms/vkms_configfs.c
> index a1c3f77fa..80f256ca9 100644
> --- a/tests/vkms/vkms_configfs.c
> +++ b/tests/vkms/vkms_configfs.c
> @@ -22,6 +22,7 @@
>  #include "drmtest.h"
>  #include "igt.h"
>  #include "igt_device_scan.h"
> +#include "igt_macros.h"
>  #include "igt_vkms.h"
>  
>  struct invalid_value {
> diff --git a/tests/vmwgfx/vmw_ref_count.c b/tests/vmwgfx/vmw_ref_count.c
> index af3872249..f6b629ba6 100644
> --- a/tests/vmwgfx/vmw_ref_count.c
> +++ b/tests/vmwgfx/vmw_ref_count.c
> @@ -4,6 +4,7 @@
>   * “Broadcom” refers to Broadcom Inc. and/or its subsidiaries.
>   */
>  
> +#include "igt_macros.h"
>  #include "igt_vmwgfx.h"
>  
>  IGT_TEST_DESCRIPTION("Perform tests related to vmwgfx's ref_count codepaths.");
> diff --git a/tools/hsw_compute_wrpll.c b/tools/hsw_compute_wrpll.c
> index b1eeb7c7c..9cbfa73c3 100644
> --- a/tools/hsw_compute_wrpll.c
> +++ b/tools/hsw_compute_wrpll.c
> @@ -27,6 +27,7 @@
>  #include <stdint.h>
>  #include <stdlib.h>
>  
> +#include "igt_macros.h"
>  #include "intel_io.h"
>  #include "drmtest.h"
>  
> diff --git a/tools/igt_hdmi_compliance.c b/tools/igt_hdmi_compliance.c
> index 02fb037b5..3ecdda152 100644
> --- a/tools/igt_hdmi_compliance.c
> +++ b/tools/igt_hdmi_compliance.c
> @@ -21,6 +21,7 @@
>   */
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "igt_sysfs.h"
>  #include <fcntl.h>
>  #include <signal.h>
> diff --git a/tools/igt_power.c b/tools/igt_power.c
> index 9458315a3..2180f5aeb 100644
> --- a/tools/igt_power.c
> +++ b/tools/igt_power.c
> @@ -10,6 +10,7 @@
>  #include <stdlib.h>
>  
>  #include "drmtest.h"
> +#include "igt_macros.h"
>  #include "igt_power.h"
>  
>  struct measurement {
> diff --git a/tools/intel_audio_dump.c b/tools/intel_audio_dump.c
> index 5761fc1bb..db06d3471 100644
> --- a/tools/intel_audio_dump.c
> +++ b/tools/intel_audio_dump.c
> @@ -32,6 +32,7 @@
>  #include <string.h>
>  #include <err.h>
>  #include <arpa/inet.h>
> +#include "igt_macros.h"
>  #include "intel_io.h"
>  #include "intel_reg.h"
>  #include "intel_chipset.h"
> diff --git a/tools/intel_display_poller.c b/tools/intel_display_poller.c
> index df333597e..c726d1e74 100644
> --- a/tools/intel_display_poller.c
> +++ b/tools/intel_display_poller.c
> @@ -32,6 +32,7 @@
>  #include <stdio.h>
>  #include <err.h>
>  #include <string.h>
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "intel_io.h"
>  #include "intel_reg.h"
> diff --git a/tools/intel_gpu_frequency.c b/tools/intel_gpu_frequency.c
> index 7df7f331d..189570dc6 100644
> --- a/tools/intel_gpu_frequency.c
> +++ b/tools/intel_gpu_frequency.c
> @@ -32,6 +32,7 @@
>  
>  #include "drmtest.h"
>  #include "igt_device.h"
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  
>  #define VERSION "1.0"
> diff --git a/tools/intel_hdcp.c b/tools/intel_hdcp.c
> index 336ea70e1..bdaceb4fd 100644
> --- a/tools/intel_hdcp.c
> +++ b/tools/intel_hdcp.c
> @@ -8,6 +8,7 @@
>  #include <ctype.h>
>  
>  #include "igt.h"
> +#include "igt_macros.h"
>  
>  #define MAX_HDCP_BUF_LEN	5000
>  
> diff --git a/tools/intel_infoframes.c b/tools/intel_infoframes.c
> index aefb7fc15..82e8b003a 100644
> --- a/tools/intel_infoframes.c
> +++ b/tools/intel_infoframes.c
> @@ -30,6 +30,7 @@
>  #include <stdlib.h>
>  #include <string.h>
>  #include <getopt.h>
> +#include "igt_macros.h"
>  #include "intel_io.h"
>  #include "intel_chipset.h"
>  #include "drmtest.h"
> diff --git a/tools/intel_opregion_decode.c b/tools/intel_opregion_decode.c
> index b0a503e1a..0ff5b3dd1 100644
> --- a/tools/intel_opregion_decode.c
> +++ b/tools/intel_opregion_decode.c
> @@ -38,6 +38,7 @@
>  #include <sys/stat.h>
>  #include <sys/types.h>
>  
> +#include "igt_macros.h"
>  #include "intel_io.h"
>  #include "drmtest.h"
>  
> diff --git a/tools/intel_reg.c b/tools/intel_reg.c
> index 49afe91c0..e84644681 100644
> --- a/tools/intel_reg.c
> +++ b/tools/intel_reg.c
> @@ -35,6 +35,7 @@
>  #include "i915/gem_create.h"
>  #include "igt.h"
>  #include "igt_gt.h"
> +#include "igt_macros.h"
>  #include "intel_io.h"
>  #include "intel_chipset.h"
>  
> diff --git a/tools/intel_reg_decode.c b/tools/intel_reg_decode.c
> index 5a632e09d..6b5d48c7c 100644
> --- a/tools/intel_reg_decode.c
> +++ b/tools/intel_reg_decode.c
> @@ -34,6 +34,7 @@
>  #include <string.h>
>  #include <strings.h>
>  
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "intel_reg.h"
>  
> diff --git a/tools/intel_reg_spec.c b/tools/intel_reg_spec.c
> index e51c90ec9..e32cbc9be 100644
> --- a/tools/intel_reg_spec.c
> +++ b/tools/intel_reg_spec.c
> @@ -30,6 +30,7 @@
>  #include <stdlib.h>
>  #include <string.h>
>  
> +#include "igt_macros.h"
>  #include "intel_reg_spec.h"
>  
>  static const struct port_desc port_descs[] = {
> diff --git a/tools/intel_tiling_detect.c b/tools/intel_tiling_detect.c
> index 7b13fdcfe..ba0a6cf32 100644
> --- a/tools/intel_tiling_detect.c
> +++ b/tools/intel_tiling_detect.c
> @@ -12,6 +12,7 @@
>  #include <sys/types.h>
>  #include "drm.h"
>  #include "igt.h"
> +#include "igt_macros.h"
>  #include "intel_blt.h"
>  #include "intel_common.h"
>  #include "intel_mocs.h"
> diff --git a/tools/intel_vbt_decode.c b/tools/intel_vbt_decode.c
> index 9451a7731..04d9df748 100644
> --- a/tools/intel_vbt_decode.c
> +++ b/tools/intel_vbt_decode.c
> @@ -41,6 +41,7 @@
>  #include "drmtest.h"
>  #include "igt_aux.h"
>  #include "igt_halffloat.h"
> +#include "igt_macros.h"
>  #include "intel_chipset.h"
>  #include "intel_io.h"
>  #include "linux_scaffold.h"
> diff --git a/tools/intel_watermark.c b/tools/intel_watermark.c
> index 4ebd6eb93..ddafaca42 100644
> --- a/tools/intel_watermark.c
> +++ b/tools/intel_watermark.c
> @@ -29,6 +29,7 @@
>  #include <stdbool.h>
>  #include <err.h>
>  #include <string.h>
> +#include "igt_macros.h"
>  #include "intel_io.h"
>  #include "intel_chipset.h"
>  #include "drmtest.h"
> diff --git a/tools/xe-perf/xe_perf_recorder.c b/tools/xe-perf/xe_perf_recorder.c
> index 6ec29558d..ef219cb22 100644
> --- a/tools/xe-perf/xe_perf_recorder.c
> +++ b/tools/xe-perf/xe_perf_recorder.c
> @@ -26,6 +26,7 @@
>  #include <unistd.h>
>  
>  #include "igt_core.h"
> +#include "igt_macros.h"
>  #include "intel_batchbuffer.h"
>  #include "intel_chipset.h"
>  #include "ioctl_wrappers.h"
> -- 
> 2.56.1
> 

-- 
Best Regards,
Krzysztof
