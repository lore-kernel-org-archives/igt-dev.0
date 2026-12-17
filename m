Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F1A606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 11:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RxI1W1VZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35CC710EED3;
	Thu, 17 Dec 2026 11:58:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CAB4A10EED3
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 11:56:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797508615; x=1829044615;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=WdWqUtJQM20zlHbKrlFlr7Tit4fr2pmR9SPjEnCQUT0=;
 b=RxI1W1VZ+Ci/3MolpofwCewFyTJQ2+s8GxxGBp8oYtkFlIsuAgcW+Dz2
 ebWBlGupzdLexDIvr3HD/9RG4iWypu5LoPXhd5w6YS9Rz7b+9RSKFUMiY
 3J9D8vh5f6qN0J7RyFzVAcQvHxChLCD4SNyc03tBUPcidVtF/kj9ldMDL
 ABDeKlgaml3zqvbr+r2rhMKHw26WGepQlpYU3u9CHcpDrFSjNZsdeKL+a
 SWD3qN/Hv/DAk5SAnRphB7zLj6MdqznXux3+oBfb9NwSmm60S3aIrRDhI
 HEemuCMdwq/2IvkXivCvDWHjvjKzQwUzm9o69xT/dF8ezx2hXRs1ep7ZQ Q==;
X-CSE-ConnectionGUID: Ek+yRl/0SbmA3ABrjPn3ZA==
X-CSE-MsgGUID: EFmkBPn0SwiSjQOvcbeudA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6549833"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6549833"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:56:51 -0800
X-CSE-ConnectionGUID: p05Fb+A0SbW4YEzRrrvHqw==
X-CSE-MsgGUID: SYkbNtsPSmqD5MBZHji8Lw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17511401"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 03:56:51 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:56:50 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 03:56:50 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.58) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 03:56:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OgCIORYcmSaq6ppyozkZXF9OwHDi9wfPkDLE4xI4jPxjmovwnRE9cJD3e7OvCvg3mMPe9vPo9arJcYCuVUmSEHTL6iJ4vQ3QRYjNhAcs4qklFWW4kjomDk74DRpwEG4B2MctHQeNAItdVENVlsnQdpdTv8T2e/jeRRXAOe9M5nvStBjy3RJBkRY4OKsH/szkVVXWiXQ0H7ZSuW4i4NAGakk8wSSRSkAWNl72xv5IRixJ78kelR9SOX0OYGjJovIqFAIMUdOFAf4bEA+47kGpcRezxdPF3Wks3gY1e3tTSKLjAQoGuZwjjomlXORfea8d7JW12iBEIsBX2iIAnYRhJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WdWqUtJQM20zlHbKrlFlr7Tit4fr2pmR9SPjEnCQUT0=;
 b=i97YOx5mQVHPnQRgz+Hh1o5lZDtp9/9BHLjHupepXOAA1zxJqDB5qKIdCxeKoqoyGMu0nvPsrBakdUedlE0r/1wg/inM5pCl8MsTjzT/b9M2QdKm0wQJfXtrYzzfXwcimC2Dk0dvolcbLSeNhLt2SHalZNz0vxYfn0Ar+edz2d8XiOt32/F0EOQhwr2OgSfkkLNY/MDDKpdwWcrdGDT/j9F4loEGtdkD69yXtSobAo0Efbyx/KIcHTS/7jgBm6vcv6UmANBGI39JkUpe8tN/Jd0MjyzlPm8y1+09/ksxecI8oTrRhXYqKnhPOOhnyVDxWMD9EcJBVM8fPc56zxligg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8019.namprd11.prod.outlook.com (2603:10b6:8:12e::18)
 by PH8PR11MB7967.namprd11.prod.outlook.com (2603:10b6:510:25e::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 11:56:47 +0000
Received: from DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801]) by DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801%6]) with mapi id 15.21.0709.014; Thu, 17 Dec 2026
 11:56:46 +0000
Date: Thu, 17 Dec 2026 12:56:39 +0100
From: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.karas@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v3 1/4] lib/igt_macros: Add dependency-free header
 and use it for ARRAY_SIZE
Message-ID: <ayPK1IAJEZzePtfY@kniemiec-mobl1>
References: <cover.1797328495.git.sebastian.brzezinka@intel.com>
 <636629d2b7da6fde9c6de8530a1f7ff074f89367.1797328495.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <636629d2b7da6fde9c6de8530a1f7ff074f89367.1797328495.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DU2PR04CA0070.eurprd04.prod.outlook.com
 (2603:10a6:10:232::15) To DS0PR11MB8019.namprd11.prod.outlook.com
 (2603:10b6:8:12e::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8019:EE_|PH8PR11MB7967:EE_
X-MS-Office365-Filtering-Correlation-Id: d3ad96bd-b95b-4c88-aa8c-08df5c34d348
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|11063799006|4143699003|6133799003|22082099003|18002099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: hu5+BwAEorffNnSlxjoB6lyMMy3TAZDTC2R7KLdU7SQoFX0T25kshe4Lt/j0sW3UYPGz9vPS9m4hpvMseNiVoE5dwSQ7EhkwY8vo85D7j98QZvKI3P7PQy/Fyp+jCwhHngfRS5cChXPccSc/d2Bb4g7KeUMBzhqnwR71rAuNw/+N4LomcuiyN2tYGJERuPqkvUTy5rfi0NgRcHrRxvGit13NgnOtGJmag7gK4ro3Jq9Baf2obHQk1Q97SLbnQwjxrqJMWzWHvC+UVq8Byj1KhcqxRadvWdh+WIGe/EyBBaG8jAlfFndL8iEpg6ki0HeyYVKBX9ZHrCIxKmcdjWp/Om3APsTxkSUACnnu4Xg4/I8q8Js5//JWymFYpru+3BYzPCBstK7uS1cr/0oehT1kifuwjmXrgKM63ZsFkE88UjH8Fa4E36IEI7rZ+jVBMqyb7JgUSjlyClLhdnWA/um8FADQixAKovS1n4j7JcCJHCaalLC8bgyZfjiO+7IaLAseEQwxy4Ltlw20iJiPSzdvdBZDW823YU4SpT076rRvTkwG7K/73ELkpHDtR/m1EXkIfJk1MQrupu5j/nPqO6lW3A9+geijKXJkp7y5VqGrdnZZikzMCgoo0/oV7Li4R9VEJvZ2QVJQcEU4nt4imRh3OXnu2Jd8G+DWCHJggsPocJI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R1JQZlU0U1ZXazR1Z3F1U1QwWXl2eGZWeXExVDVvc204aTZqVTQvYktUKzJP?=
 =?utf-8?B?d3BBaEgrL1RnL3lHeVRGZDI3TjFIV2F2RDQ0UU9Ob21rRDlXVkthaEs0TmZw?=
 =?utf-8?B?MTVjTnUwQzFOODlGTjRjbFFydEhkcXZvTm1xQlVJU2RJN3RCRXEyYk1BNTVu?=
 =?utf-8?B?b2h3N0xvZGhRNGU1YVVYaTRzZzNudTE3YVI3VjdxaU1ER3FYNUR4aml2NWsy?=
 =?utf-8?B?UERzT0ZQWS9VTGs1MWVCakt1ZDAya1JKNS8vcGtVOHNkU1Y1WHFMblhPTGNt?=
 =?utf-8?B?czM0aFZPc0ZJa3N0M0NJUE82SGtFRTZESW5KdHBhL2N1Nm5wa3pnbnZQMGhU?=
 =?utf-8?B?K0ZhRkVzUHNxZGwzeGkyMTE3Tlo4dXNpcmdjMnYwVUNvSldpeDNsTTNJU2xk?=
 =?utf-8?B?SGFxRnBVZjV6N0h6TGRQMWFvVjVCWENxZ1hYOHZwbTdMY0NLcnJYRG9Sa3ll?=
 =?utf-8?B?RHA3NHQrS2ExUjdMZTAydzI2Q2JTdjFkU0VZbDE2UWJIZmxZZjJ6L0ZqQThZ?=
 =?utf-8?B?SytGdFNpMGFDeWlYNkZpK2ovcFBiMDE5WlYxK1ZrTFNSV0czUDN0ZEhDd2dZ?=
 =?utf-8?B?RDFiZ0xiYmdBczcrUDM3b1FCcmd0bDhTeG1KWGlaamRIQlc3VUZJamRpSVlx?=
 =?utf-8?B?Umt2VjlVbWZVM2JHZmFyS3NBQ3dNQUxiN1g4L3hzcVJ2S0lGM3ZibmZaejlG?=
 =?utf-8?B?ekxrOXpMZ3Nlc3dmQ3NJY1ljejZLL1J3cEhRNEhwdmJkQnBuUWQ5Tm1VaE9X?=
 =?utf-8?B?QkljaXZxbDU1Q09BVm1Jdlh3ciszVjByVEVnb2dXbkRaM211bVd0M0RPcEIx?=
 =?utf-8?B?UHBoZy8zZDFkc0hTMHJ4Zmk1V1Z4OWhjNTM3b1I4VnZSaS92aXhEZzFWb05p?=
 =?utf-8?B?cng1L2txMnpudS9IOGlMVDE2bUhUWXk3c1dtSDAyK2Uyd2RvQm93c1pOb2Vw?=
 =?utf-8?B?Nmh2ZVp4V1A4cWJYTFhGSkUvQkd5a0pMOVRzTElHTit1bEFxYVdGYkd3VXdk?=
 =?utf-8?B?cEt1Uk9vMWpIQmdZSmVmUzEwQzJ6cmFsSXR1SzJ3dENqZ2cxT3RnQkxlaFYr?=
 =?utf-8?B?UW1UVitrbDVobitWQm5wTi9vTFYxSVVPZDNSUzZ5UlBjV0ZIeXdkOForQWtR?=
 =?utf-8?B?bkhHdW4wNlkvUlhFUDRqWjdiZDZUVkU0akdwcWlQZ3h6RDhXK2RjbmtQd3ZW?=
 =?utf-8?B?R3FFUHJROEsyazJXampCTU5LOTNHdUxGR3VsREV0azVXQlRETjlCOEtJb2pZ?=
 =?utf-8?B?U3Vld2FqQU9YUEpTb09VTkJTVVY2YWlXM1hKRFgrL3FDQiticmlWalFrZmdN?=
 =?utf-8?B?U1BIYjZCbVR2M2pQQjg0cDJ1N3l0OHM0ZkxsbnNkNTJBMEZJa2E5aW9mcE1X?=
 =?utf-8?B?Kzcxei9aVFNFMUkrVG8wdWpxVHJseHN1UjJiT21WT2xtMGxvTmRTMWVHeGI3?=
 =?utf-8?B?KzlKNUhMWG54ODN6T3c4ek1RVkRsZldTSnpjY0N6RmdSWU1UdHJWU1ZWVWxw?=
 =?utf-8?B?T3dwS1pFYys2UWRsSUhER0NlMTFXOTl5b01KYVRHSTZ6QXFqZE5weGVrWmxn?=
 =?utf-8?B?TmdJNzdDUzkrSjk3QkJ4S2wrZTlmamp4bFVrRVRoMjFabFRXR3JDcjBzZUNE?=
 =?utf-8?B?S2tYTjRORGpxcmlRYUNaR1VlaDZkQ0Q1dWJzMFpya3VDV2FwVE9oOG5sTkx2?=
 =?utf-8?B?YUxwNThhdkgyVUwraDQ4NkJxZjgwV1c4bktBaW5aUVpJMjVQMGFJTkVtYWxX?=
 =?utf-8?B?WDNHd24xZXBzNmdMSmlxdERqNTlUZ2p2TGtDdFdQLzhEUlFjMjBVZEE2QUJx?=
 =?utf-8?B?WCs3OXF5Zkx5QWFKQmw4elEvRHRwNW5qWTgzQ2VGZlhtYlJmcFJvYVJzbVZ2?=
 =?utf-8?B?dlNuM1J4UmIyTHpBUUVEV3Z5VlZoaGx4aE5wcmxrTjFkQkE5QnRRVTQ0M25D?=
 =?utf-8?B?ampocWlqaDZWQ1gvYVBmSE5zVW53S3VvTGZFKzVsdjIwSjRwQktLVXp0OWtk?=
 =?utf-8?B?ZjljWXc3akN5Q2JnNkt6MXdsMDFYQkpGYXBwY29ockZpbEt3ME9mdm5BdWFF?=
 =?utf-8?B?MDVTdVNkMHlzRVhQZWc5aUVBQjRvcWJza3doUXVQQkZ3eEsvd0Nic0tObnFh?=
 =?utf-8?B?MEx1RlAvNjZVYlpFMW1kNTA1eldQYkYzMXBQTWlodmpzSjlrZ1BTOFB1bm91?=
 =?utf-8?B?M0gxNnV1c0hzM1p3V2VVcWpyTmhVQU5LV3FxWXlnOXI5bys2dGlYNmx5OXox?=
 =?utf-8?B?ekZyNE45RDJvRUVRSTY2aGZBZFc3LzdoNzl4Wm9vN0FRcDNkU2l2cDk4U0hy?=
 =?utf-8?B?S1p3b1M1eHQxMFczV1lMcHA1N2ZGYmFoNWVsZTRSUUhpTVl5emdOUnRaaS9y?=
 =?utf-8?Q?2e9W+T3HvneZWTns=3D?=
X-Exchange-RoutingPolicyChecked: TyNqWd3zZzmhClbZMXFSecrntGxx3Eg19/j7OydsDk9cncE9w2UY5OeKPnwS7ypFk/bfZwDCR/Ge7M0Q6JsOc1/Rmk13sKxBPgc1+NiLwkQzV8a5Y65JsL8j7EhLX7SthrDezPTUZjZoAbEr4qSSkFIQU3EhpmyFvSlqHADqjHotP8jlMpfC7ueuw5+4nnjcp4HIzjZW78GFoRKtcD8v+c7Pmhz14L18op6Nv6eyh1coelr1379a7N+UsVqmHVCnGGljXSwJrPkcMvdZDhpVEzUHS1Kp+uQAahO9IfGd/eERFn1EM6k48HdumHH5nido3aBSWBNCREwF2duaTqSM6g==
X-MS-Exchange-CrossTenant-Network-Message-Id: d3ad96bd-b95b-4c88-aa8c-08df5c34d348
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 11:56:46.4838 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mBQ8zVt4DnTTqTdUkxEUMi+5ox3KXaqlsj2O+2zz7XCdyeIByd+6ZZUKT7B4CRBI9aKT90SbpbrU40ckXb99l+5P3uzatD3gJpP27MeJXwg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB7967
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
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

LGTM

Reviewed-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>

Thanks
Krzysztof
