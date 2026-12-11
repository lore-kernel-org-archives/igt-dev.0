Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49FDB606A31A
	for <igt-dev@archiver.kernel.org>; Fri, 11 Dec 2026 21:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lG6c/KU0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EA3A210E0E1;
	Fri, 11 Dec 2026 21:58:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4D1F310E0E1
 for <igt-dev@lists.freedesktop.org>; Fri, 11 Dec 2026 21:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797026226; x=1828562226;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=kHZmcOmY6TsXHhbHz6FAJdu2f7dXo9MrO4RgLrYCuC8=;
 b=lG6c/KU0ZRdDPJSXAhTKTZwdqV1JrfmnQdPSRwxOgsccjtLT/py6ych4
 GH1z05jbG3SoPn4ahQ82MX2ty/acKkqglDWKGOBjA2qLBgbSZn62hVm2/
 SOPsZRlRl3q/jFiWkLKlwRFOAKQOUdYKLS1if7RXJLvssT+3xbNFDzvsL
 U4v3YMn6OlZ7HLnkPIiK2HGiZ4OhUNlhD+2Ej3BJSocuHkOPLgZS+kzhL
 rsKcCbi6jJK6p7UAwL41Lm5NS9SVxrYZv7SxcOZT3nqxVE4YTeVSxiN/G
 xGOVLM/XZPxDa1y/7U14ttrI52dXpXfCIV2GOQT9kjghbUaodH6LTAW8g g==;
X-CSE-ConnectionGUID: 4liCeqs4Tg+OPGridikAuw==
X-CSE-MsgGUID: Snd58NcET2qU+Iml1b4zqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5974370"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5974370"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:57:05 -0800
X-CSE-ConnectionGUID: b4i+M6fOQOml4Slq7jAz0Q==
X-CSE-MsgGUID: MlCXKJzHSUqLQYWrtO467g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16384279"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:57:05 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:57:04 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:57:04 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.18) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:57:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dJtaCwUsnUoah8ZjEE8EAoFvuru5y9Np/jBNzTS+PnKbQXf3F+i+2M8j6swi/3zNYUf9+aGWf5xBJN93mMstRZRkxdiVfOSSGuRMhxj7Yp26i1eayBALQhn1INFPEiVnK6lZOYD2GvjQQN6i8oYJ7fHU1bNlHDCB2HCt1QieQ6DCnZ/kkKXEnSRtLmogDReRsKPHrILfzjmaP0NWOdo5JmdzsI+NS/UDNJ/l0yOpxSUs7G94lWyIT0GUM0+qOfyj3+8+CAjBnQnwHGvRF/MHndtsUhdc8+M7eKADy4zEiWeTxe3RLu+6ROR0YPyrcrkRoYAp1KbnqmI9zKh5pRN05g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kHZmcOmY6TsXHhbHz6FAJdu2f7dXo9MrO4RgLrYCuC8=;
 b=xToGL5+HJuRyP+n/pyRQkmEf57GQ78iT3+RMhP3CEY5PvUPd3fF7O3fIvY9VrgRBcb9F48s5bFnh2eJCL/nTGNv8nzVqSP2TDJQqZWfJP8MbHqNYRq9Wnc2EnBInPqEnZsVAQ0+T+8TwGqdTQmJKnR48ZOk7DwyyfUQzbh5ulFD7SmUVHlSYSOIxqe3/XmAxCJ2H2DeK/qQELBx2OLZflhZvyvBTre6XL1xAEvvIqikZZfYxxp0583KEkHiNZ+/i5S3CwJD51pOGa7FYGjEE17aujR93aYTXeCE2Jh1itOGz8ZhdLrgPnhB+QjcaeQfXLKc36iU4EPmF5rnX9a3qcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8019.namprd11.prod.outlook.com (2603:10b6:8:12e::18)
 by IA4PR11MB9203.namprd11.prod.outlook.com (2603:10b6:208:55d::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 21:56:55 +0000
Received: from DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801]) by DS0PR11MB8019.namprd11.prod.outlook.com
 ([fe80::fce1:3bde:b383:e801%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 21:56:54 +0000
Date: Fri, 11 Dec 2026 22:56:48 +0100
From: Krzysztof Niemiec <krzysztof.niemiec@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.karas@intel.com>, <jani.nikula@intel.com>
Subject: Re: [PATCH i-g-t v2 1/3] lib/igt_macros: Add dependency-free header
 and use it for ARRAY_SIZE
Message-ID: <axxsM5rdBsM2saHZ@kniemiec-mobl1>
References: <cover.1796904868.git.sebastian.brzezinka@intel.com>
 <53defe1f574bd44ef52230f24f01b6c21aa077c8.1796904868.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <53defe1f574bd44ef52230f24f01b6c21aa077c8.1796904868.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DB9PR06CA0008.eurprd06.prod.outlook.com
 (2603:10a6:10:1db::13) To DS0PR11MB8019.namprd11.prod.outlook.com
 (2603:10b6:8:12e::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8019:EE_|IA4PR11MB9203:EE_
X-MS-Office365-Filtering-Correlation-Id: 14fce85e-f4c9-4078-5914-08df57d1ab58
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|261102123227099003|10067099003|261022115727099003|261021121427099003|261026121527099003|56012099006|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: Zk6GPomODA8Fp6ntHrupK9eLnGHsxi4YTfiFGJ91vjhM95t/XmxwpLZc1RsMyLvz5TCSmhpypOwEBR2zmCZZin5E7PqaHjTAs0P1+SYkVep8eJDfLgxxEvl16iG0ZqfDFTzUIEXgnEbhFOec2IAEmrTspSTf5oq636QRqMvWU9XYLYBiSU0mEbDn+V4LkRro2C4/LKINhNTKMftuqWR8D91MAj64T2e+P0vEymNeDIJs7f52dijfYBdEpH/RwT3c5RAKADrY2v934+/BBQnwT4MHOQ4FzZZy9ZynFD/pZgP+LMy5Sx+cEPXIoc4nUIEvI0McQFJypokA8ys1Oe8XG0QciVG4RS+Jn7nhAw241QH7CVecttVesb4UvNt59a0jsUURZfMV6WSxe8ozOhnOXJRPzStYyqPlO2HdGOHpZiivjLH+6x1jEwqDkEx4evgIoBVpZCY54b7GWC50sJ1hKx5BOlRiUIqjSja2t1BqWpy9X7mQsKNXPg6+mUDsDOuaCH816v8b+cTsl234xqw3oucSC1VFDdZXsNx/pg+TyU+hLkd9BWsv03HYV1EP9llxsNluwNyZrkMC3o6gvDktrvTy3L94HBgCHMQ62c96rIrbvPlQVj9A9FlsXgBLdeUnbKNrM+19joBpTvuV1UZKjdhSoE4rDJ5pASztjVfWTEA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(261102123227099003)(10067099003)(261022115727099003)(261021121427099003)(261026121527099003)(56012099006)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y2ZlamNzYkxvenZhZisxMDBQN0N4RVAzcWphNC9xaXV0ZmpncC9VcGZoV29m?=
 =?utf-8?B?WDI0Vis4NnlpaUYwTlhBRUg2cWJpY0tkY2dVNXVhSzgzRmdhWFF0cWFONjhE?=
 =?utf-8?B?OTZDVi9NSkRVbS9CbnNXcWZKOXNXMXNiVTVRMTFPV0ZLZXg4bjIzbDA5Mld2?=
 =?utf-8?B?bWxQK1loRW9xenRlSWtNdG9Md3ZsWGNCV3ZYN2tXNTBEaEZxVTFxcWczZWpW?=
 =?utf-8?B?MVBiQVZJZXllRCszQXA3ODk1TFBnZHVVTW56U29VSkhKeWtKdExpcDRGaC90?=
 =?utf-8?B?NFZoRmg1cTdQU1ZHN1JVNDAvQzhSTHowZW9kQXBtN3Y5Vmk1YkY4em15eEFI?=
 =?utf-8?B?UXAwSmEyZUphY1VqYUJWVDZLV2pmOUE3QnFSMmpNTGtBcXZmay9XaGRBZGNt?=
 =?utf-8?B?b2E5dkxwZFhMTDJqb2JyUTl2RWUzeFhObHlnaDRnaDc3aGZpRWFuZTU2bkUy?=
 =?utf-8?B?QWMwbVY3Q2h2ZnkwOUk0am1zVGt0czNOSkZhdDhSMVRaNjBHb3pDZnlsRkVE?=
 =?utf-8?B?cmh3djg2SDNYY0ZESTJDek9wT0t0MjgrR3I1b01iTmVBUDQzWTJkUThxWkw3?=
 =?utf-8?B?YU1xTnFhYWd3M21ndlR5MThXRGV4RVFqWDJ5dCtGZlp4cHFjQzFjRHFJdUhF?=
 =?utf-8?B?WkUzUHo3QW9RNmR2S2hPNWNVTHozU21kV2VTSTV6WHFWVlZkb3JZd1RuNUZk?=
 =?utf-8?B?R1RTNXJJK3BBNEFWV1lEN0RpR0ZZQWRYbWpuK01oOGlBbkUxUlNMQXVNRXZW?=
 =?utf-8?B?ZHlIQ2haWlRCMjVkOThPb3VPcTMrU1E3dU1rbklpeG1hRjRoWU9oWklncHZO?=
 =?utf-8?B?OGx2SlZWczczVTB1R3dMeTJ2TTFqOFZtOTgvb0JkdkRmNGlMYXM5Lzk4ZVBk?=
 =?utf-8?B?U2Q2eVZDQW81Z0ptR05ncC9SN0FsM2NIRnN5R01ONUYyc2drS3ZmZDlXRVl1?=
 =?utf-8?B?RnROVGRIYXIxdjBib0JiL2hGcDErSjFucWRMMXFZODdiellHbVZnZlErcHFV?=
 =?utf-8?B?NldqZW16b0s3VnYrOEdIV1lDR09oOUg4aG53cFQwYTk4eDhHaUhCTkQ5OGdQ?=
 =?utf-8?B?SW42ck5vc25yNFR6UTdoengydUMreEpGNytlMTlnUDB1TjRHa1d3b05MM2tW?=
 =?utf-8?B?UXEzaC8zZXdiQzgzaXZxY3BMRGtHanNTTmU2ZE53MHhYTU0xa0NwNllOeE9o?=
 =?utf-8?B?WjFZa1VOWlhtYXJlVG40OEwwc1YzOXpDSGwyZWRsYTZBb3lzaEI1RnZpVXAz?=
 =?utf-8?B?d0JES2ZTY0pUV2V4M2pYcm1ycDh2aVVkMjBiTXpMWklLc1MvcURHUTJUT203?=
 =?utf-8?B?UG9UK1FtY3o4cjBvbjlRZDRDRDMzUk1XS0JjeVBEVDduSlJsOGpzb1RJWi92?=
 =?utf-8?B?VEdwanVhOElUNVNEVktIRmtMSWVXZUR3WjhSbVd5b2lyazlJcHJMb0l0WHlI?=
 =?utf-8?B?MjZ3azU3SzhPeGxkVUU0a1lKTGlVV1V4ZThGamZQalhBZVY4VUo5TXdzVlJE?=
 =?utf-8?B?TUVmMjN2UWZIRERtWXREcTdET1dIRnhERWVNZlZ2Nk14L0ZoVVQ2K2JJaG4v?=
 =?utf-8?B?WkJmL0czdlFwSy9JS3ZsOC9QSXhQbWpVeDlDSWRzaDJQLytLdnU1blRNMkZl?=
 =?utf-8?B?QnBLR0xXNEx4Y3V1MUZqckR5T0F2eTk4ZlZoaG9FejZmMy9xN1lITjVQb0J2?=
 =?utf-8?B?KzhzbjFuY0M0SlFlNTY1dFZNMEIvSVFPYUVuTG9JZ2pIWUJOVExyc3RsMVI0?=
 =?utf-8?B?WWJ0ejlWSi9PZ0xSbVR0dXJ2dHdreUdyMVlhUVk4c21kVWErL2Rac042eURh?=
 =?utf-8?B?UEZlbXVkcnRzbzZPWXFVRGNXeWtINUhuQVF0ck5UckpFTEhGREJnVllIN2VL?=
 =?utf-8?B?NHpBUXdlNlM5UmVlcVAwQkNaSThzazlGc3lyVlNMQ1Z3aDBxOGRxZ0pCSG5I?=
 =?utf-8?B?RjBCR01JY2lTSUROMGFTclRsWDB6aUxUck5sc1MvZ3VlRzc5ZzZBVFhVOGg3?=
 =?utf-8?B?dzlQVW51L3FFb0FzVEJtMlA3TkpMbUFOS3J2NENkdkVabGJrZ1VqcWxrYWtw?=
 =?utf-8?B?dCt1MENYMit2R0NKNFgzdllsaGZsbE4zeG9rcWpJQW5Hb25Vb08zWUVEa2ky?=
 =?utf-8?B?NndCRzY2Mjl6SnZoYTNrekFrd0QvbjJmUGs2bE9yUjg1djNKSGU5NXVYYTZk?=
 =?utf-8?B?NzBudU84MHhCaDlKaEd2WEx4ZXQ1eGhad2xhaHI0OUd2UDBrc2dEWEZkYitk?=
 =?utf-8?B?aHNLM3J4VSt0b1dOUDF6TG9QdkwzWDRqVGRhVnc3NWtlRW82K0wzVmRyWHJi?=
 =?utf-8?B?QU11U2ozWHk0VWw2dWdJRUNGeEw2SDZDdEV2NUNMR1JSVWw1MVR6NE5DK0dz?=
 =?utf-8?Q?umowqRc9g2l/0Wis=3D?=
X-Exchange-RoutingPolicyChecked: GPPcTV6rO+K2L9CIIHwjXaEIc8O2aDR24shnSKaBRiZewbzh/veS9KY3EaT3ewqoZnM+9T8MEiOZHx15GtFUqjjr4QYL3mLhpYhHfiv8FRbCCLXd6OPDHxxih1gAqZ1ktc8liKpsLGyDAzhqGtzegfUbaiOX39IxgXkRk6+O8iIZ0UQOzfcKmE0wVXN/rw/vtgqOq2Saj1wm7jojbrTkSeUk+CguQZDKwty471CankhgMNYvQBg52r6Y4xxZVxJF5MeMWHdv9arXSprqSJmP7KlVSw1rLjt24am0PD/2DL6GzMHR3f5cW3cIsc4tnrhUK2qJbz9GCEvJ+j3m78tYrw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 14fce85e-f4c9-4078-5914-08df57d1ab58
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:56:54.6564 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qOwY5Xb+4zKshIAJhGLFsZpLa/Bau39YUhdy2MfNOuOmvRrqCHVsLGadcaHYUbE9ls00mWfA/yLpU0spUQCz4s3/9wWC8LludgRJ6Smmhpc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9203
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-10 at 13:19:05 +0100, Sebastian Brzezinka wrote:
> ARRAY_SIZE() lives in drmtest.h, which drags in xf86drm.h and igt_core.h.
> Tools and small library objects that only need the macro have worked
> around this by defining their own copy.
> 
> Add lib/igt_macros.h as a home for pure preprocessor helpers. Move
> ARRAY_SIZE() there.
> 

Probably out of scope of this patch, and this should IMO go in regardless
to get the separate file started; but I imagine you can put more macros
in igt_macros.h? for example ALIGN() from lib/drmtest.h seems generic
enough; tools/null_state_gen/intel_batchbuffer.h defines its own ALIGN()
doing the same thing. tools/intel_watermark.c (to list an example random
file in tools) has a MASK() thats just bit shifts; there's 9 (almost)
identical definitions of MAX() in the codebase, 7 distinct MIN()s, etc.
I think it's worth a follow up series to put all of the very generic
macros in igt_macros.h, especially since there's (seemingly) not that
many of them and it's not much more costly linker wise to do that.

Otherwise LGTM.

Reviewed-by: Krzysztof Niemiec <krzysztof.niemiec@intel.com>

Thanks
Krzysztof

> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
