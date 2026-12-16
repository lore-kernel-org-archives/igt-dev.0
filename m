Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C989D606A334
	for <igt-dev@archiver.kernel.org>; Wed, 16 Dec 2026 18:56:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ab7pZP8D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7CB3310EE8E;
	Wed, 16 Dec 2026 18:56:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1E0110E9D7
 for <igt-dev@lists.freedesktop.org>; Wed, 16 Dec 2026 18:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447324; x=1828983324;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=YQqnpHjvSr6ajHA2qR5kklywK7JXEhY8rQZoi1vRh/Y=;
 b=ab7pZP8D75b80BXmPtnJ1sGthKlBGc99GESSWA8K5s8oFkbLfWgpFg4h
 /yed/c935ehgKmps/ShZ2rWCo8sUs+dXp1FIl39fbCBkOBuuNVa8YJQWL
 PoIXbbi+lqzfaJ1Rssq8nN7VCBdgt5dWCDHa5sdOFZa5u/nbqkfryqvKl
 +pbckV/UBe8zPUW0WubpO7gu9o0rQ0PCf0YPCv3NDnGQ3vqGdq2aE26qy
 RWEEF7AXPoj9Zbksm7NZBnpsLoUf6rF4iktPCSR5gEvCkdo19YEYJr3Un
 vRfrAfPwuw/jy8h1/+JqblSbJPlMsnU6frNbA0oWiK1MTHabFDc3rSVJp w==;
X-CSE-ConnectionGUID: cxt5NCeVTj2OOl24CBOi5Q==
X-CSE-MsgGUID: Vovq5eOlSeCNANAmrs3hUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6552212"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6552212"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:55:23 -0800
X-CSE-ConnectionGUID: flGRHhdfRPqNTLblMcNWZA==
X-CSE-MsgGUID: 2EYOAuSpQju5mm5XDLhAZw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17215850"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:55:24 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:55:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:55:22 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.39) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:55:22 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LtmtQEQ7NpEV9LF4514VB11vC9tYCTBugZIFjFTdaRs84U/VR7BZwB7wTV1LaCVORTOxMjrsFZ5n3ilfoR6uC6SXspqeVGNL8efVPBAkI+9fprYmQRXR/6btzvpto6u/rXQ7Tx7LGLQrRVkwM8Ei+ZzJWEuYwa4DTfwoms0g8EsGnpa6gFc4EnNbXaAtHsDXUDWTzSC1pMrPeQXPmHA2t7t/az+G2qURX9q6W8+y3m7mA3P9jPIVvSV+RQ0YTTQ+IqvauSIw+yBxMLgbu9HgoRWLGt9p5UCWgqAWWW3NEgNbaH8F/cTDB0dqebEFi4visqgbZemmlYDF2UHvLjFJIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YQqnpHjvSr6ajHA2qR5kklywK7JXEhY8rQZoi1vRh/Y=;
 b=UI2lP/pySkJ08PbAXnHViQaZcdos0uH4rUcf6oQqtH3MsZISOfnq2iH9eQEYPb/T0b/CTdE+vyUjtOmCA0/B/90fGdHB+yRx49ZR6BDItbYzJRxOYf4o8K1j10sri3ud18PrPjKO5C4CyPslQDm3N+09y0L5SeioBIhvU8jF0+IEmI02voEbiQJBL9UBAa5z5ItpmCXQLFDM4qiTX4skISNcbNlLdiQ5vD6GcGwnmGj6qgxlMgnzdIcSZ5bHuV2Wja3vzfpbqhM48mgHEgw0ARFv6lwFyYW3LNFsUlyCkIkrb2wEZ+Cuk0Qx8/5MwFo4gHqq8opyWnSvEpxD9jLZ6A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA3PR11MB013943.namprd11.prod.outlook.com
 (2603:10b6:208:548::8) by LV2PR11MB638815.namprd11.prod.outlook.com
 (2603:10b6:408:415::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.16; Wed, 16 Dec
 2026 18:55:12 +0000
Received: from IA3PR11MB013943.namprd11.prod.outlook.com
 ([fe80::1766:4eec:eeb0:13c2]) by IA3PR11MB013943.namprd11.prod.outlook.com
 ([fe80::1766:4eec:eeb0:13c2%3]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 18:55:11 +0000
From: "Bai, Zongyao" <zongyao.bai@intel.com>
To: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: RE: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: size
 processes-evict by VRAM region
Thread-Topic: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: size
 processes-evict by VRAM region
Thread-Index: AQHdjPOET6DzN4UHhEyEYeDaWyXKPLdgAzUw
Date: Wed, 16 Dec 2026 18:55:11 +0000
Message-ID: <IA3PR11MB01394328062458FAE99E65283EE05E2@IA3PR11MB013943.namprd11.prod.outlook.com>
References: <20261216002206.3049344-1-zongyao.bai@intel.com>
In-Reply-To: <20261216002206.3049344-1-zongyao.bai@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA3PR11MB013943:EE_|LV2PR11MB638815:EE_
x-ms-office365-filtering-correlation-id: 191f79d3-5a44-458a-476c-08df5ba61cd6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|5023799004|11063799006|56012099006|3023799007|38070700021|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|261009223027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: XFNaPpSs0uaKrS5WFFFQdQTSSxFIMXrJVhkLCC9NAs2uF4BL8HwGaHHypMVvR2nub3YeQUCytFSi3wELedooUV0xIKdKMFA4PvPlF+QVI3R4C25ijpvWgN0IRKwRp+mEH2IBNTg1CZ84CqeH3LONjk9Ohp7p223J+BjKfl0oIoxF1tqh0oQ6XhBU0djO4YoGtFWoSPdkw5emW4XNj8PnZJO3RQjYqKH5G8UtCntuIsOHmLthyWbVO9nSGASwS8yAw0cKPd7iubYX+AixbSQboSp6lZ7bJbYQ3txrJSA8Ennt8trC2wL+OfAlp/ndWrYxpSlcsrR8CcWmtVBMKIYYJqyJ4iqG2+SS/cc6KQSXkt4N1eLZQJnF+oz9Q+iWiN1Jhcwzb9pVfL1vGelJeLBe7ZznVG8yTvM1OWNlxsHwpU8fhaGD9+wbHNjZHm1eL9c86CB01pOcB+O5YjjizVgd2dR2qiyR3y9fEUG9GAUXgpoGyrAKawHvnZxQrDupXPudjoF5EjJOeso+HNrsxufE19ZOfJsMv9IodSbPomp9WB+zmU1XNWNWi3KSEZd6VAQUUAoU7dDof2B8LlRd13t4qDt7l3gbIt+UU5wtzUamCivCzkx5SugwN8rgunoOwdLE3so3j+GleW9A34U1lN3c+nw5qkZF7Q5sX16m0gnLnn6Gb94xXvAIFcuARhLzSquJVL5EOdpcbwb61UfYYUhd/A==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB013943.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(5023799004)(11063799006)(56012099006)(3023799007)(38070700021)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(261009223027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?IvS6dTq2F+quwXjQM9Bsf+2B+uvu0PX93eWZ//UfL5xCa7uq0+45Oe84+HgV?=
 =?us-ascii?Q?aOmJDUo8+D9wO2Bz101sYAjUkXiNgBKLDqWHRgykQFonmCowunTYEvuc+hw1?=
 =?us-ascii?Q?n8dtGiO7UUwS5X4OOTL7eQ3zWQj8eIfVj+CxbCAFgUJ09sT8Zx52BQ5d47AT?=
 =?us-ascii?Q?5RJFW6WiKRfv1q407CPlbdLxDoDpF1XxTkHQdrxvxn2wHFYWs0O6LzwCkaSc?=
 =?us-ascii?Q?ue3xvBaeF0oCpkC6BwISX/UVH6CeMV6m0UtnrRev2xR7BEGxizH2Vh7tJlzN?=
 =?us-ascii?Q?WHPBrGSGd2LBwomFOtGenTUsSILgisVplEmRYqEpqxOQiU1JoOsiBjge106O?=
 =?us-ascii?Q?uKWoXw1r9cQTqHaWUiuZGBZGR4m7oZmVnJq1oy/V+4il2Jz4iviv47+1dJuc?=
 =?us-ascii?Q?Ev4XzGYfuBhMTpaFtRi31Ve9Xg3B2u5QIFNT3NsJXtiB7dXPMWIWwGXJKXYk?=
 =?us-ascii?Q?10dYFH+hRpY0yo/vREuLDVNWR/QlNzsCu9EI7qIFyWeF+cy76Wzpgl7v5VM7?=
 =?us-ascii?Q?ZhcheiqaBCom5Tcmw16NWZlfL6yqqlX1rYp65q41WUumnB8qPC8LENmtJDWS?=
 =?us-ascii?Q?YsHC19LSpk1f/gQ3i/Cps2KL4RruYJ0c7SZjKGjLefwNLVH3/X5A/Q5rPOxs?=
 =?us-ascii?Q?7SLJBUHWZb18FT7gZEwidZWrwSn6TnUECSqrVb2VWGOFgvHDjgO7Gck3//CY?=
 =?us-ascii?Q?7ybUo2eydismekT7GvVtCv7cpAqgZ66PsAy86sISJQFuYn+ObER9imqJzfJi?=
 =?us-ascii?Q?MvJEaVdyCitOkVF+MGcTqkJHpv3Iq6Rxa0Zb+2aGfyNpcBAuWScVFhZ0xaJj?=
 =?us-ascii?Q?UtuSrY5fJFjzai51koJu1lyqI8k8+AoX1QAqpwOcSmJrIRf7R6LsrZwKWAL+?=
 =?us-ascii?Q?1DWlFL4GUwugaxB38esIcBdvj5h9BFsyWD4GsvQvKp9xnEoYLzOx3vcQI9e8?=
 =?us-ascii?Q?rD3kY5jEYvyptQDrthyaS5zRnAyw89azzbpGUeD7uD+1vfVP71pg/vjrr/dr?=
 =?us-ascii?Q?nzfjXBlZXBW3VVv8ScQTLRjPeRxCcg6Zat0X+6h75F5VeO6kljvdoG1XsDQY?=
 =?us-ascii?Q?Uq9NQQqWZPSfPoKFAIqd0pxnW1XpUp4MICsWw47ywjosYoaFUtrcgXq1/6jV?=
 =?us-ascii?Q?mgaxe7dTtAZq7SHedcTi8u+E1+mMTLQVj03h47xtbql1JpqRofqhey/+FhO7?=
 =?us-ascii?Q?+nUxD9YUCRKCcwI5/SVork9taY8Fzxf1NF9nRp+BO4wSXRY22Ne6o+otiSuP?=
 =?us-ascii?Q?NOOFfqL8e8hag6iYK1MsqbKUIxO0bJXGNXqsLu9qmJknGFhqcGn3QEEZGaMw?=
 =?us-ascii?Q?f5zWNbeEEeTPSQnQ0tAHDZ638U+4ljp3a0xOy0pBJUXNqPoa6+fOJJy6A741?=
 =?us-ascii?Q?uB1mC0m2Kh0c4UnEo0sCOEclG5RuKJt4uRcGe0A0frOZfZew0IRfE8TR0MN9?=
 =?us-ascii?Q?HvGQaswvoRQNtqEqIhXdic67VApr6vuaX3fRSiXgI/eUvADQ4emyFBmcj6cL?=
 =?us-ascii?Q?5jv5z+vl1esWr82RmixCpJXcjL7T+FVnnfzrwtWVnhjo36DhPYsBC/9ua4eo?=
 =?us-ascii?Q?6Q6xM4SHl/C6c/d5dLrtTTLjHJZEtMCt/+bZ6qHrfQ1rvbveDdTYxLkZiQOH?=
 =?us-ascii?Q?aWgYF6OfRtwhVOhN5jaVMwFKiW7m4E8vzIAXW2YQKHd+T7YPjmpNK9TeSnGA?=
 =?us-ascii?Q?IVM5cSUC/2mx3cGG4wxvaumjzVLvNpGNaphdL1lXEypA9W6R1RRsdLfcFUtn?=
 =?us-ascii?Q?h2I9kQJmbA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Yrgj7qy/JJFXUvO7Y88uLiPqP6l8iXoXLddGno6YJj2IUflbo0K3xP5rhoM4OJsm91ZKXPmWbdn2rpErwyAfEMK2BPR1jFMul8JNclc8THy6/syfI3BNnOki32NjS8bhIz/0ygeU6ypImPzNQ+Tafan+2RYsYMPahgmrfInYExL3AhaESs0Oe+hjEzxMZfgLk8C1q/dDXz/7Nms6S80xhtsRFWU7qm21JSDhKqvcNqmZmemHnHl7MVFr4AE4tZskSNn5P2GmdMFWXiAhVkKyNqGYa4uHqN8T8+7SLhuF96mjiC7PnXkZdwI5e7QWfeVykC61RS0aNAwxZXc5MEVwWg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB013943.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 191f79d3-5a44-458a-476c-08df5ba61cd6
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 18:55:11.1613 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: OZnoC8TBhKO70A6QASAZeEwjNSX18i9uGOnisqNwSNMZ9Udcbxmx4AkJ4NqHeq93VXvbFXFkxeziJHgOxe0GHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB638815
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

Another fix needs touch tests/intel/xe_exec_system_allocator
Please ignore this patch, I'll send out a v2 patch soon.=20
Sorry for the inconvenience.

> -----Original Message-----
> From: Bai, Zongyao <zongyao.bai@intel.com>
> Sent: Tuesday, December 15, 2026 4:22 PM
> To: igt-dev@lists.freedesktop.org
> Cc: Bai, Zongyao <zongyao.bai@intel.com>
> Subject: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: size process=
es-
> evict by VRAM region
>=20
> processes_evict() splits the VRAM between its children per GT. When sever=
al
> GTs use the same VRAM region, that VRAM is counted once per GT and the
> children allocate about twice as much as intended. The excess is evicted =
to
> system memory and swap, which may run out and get the test killed by the
> OOM killer.
>=20
> Plan the allocations per VRAM region instead, whatever the number of GTs
> sharing it: 9/8 of the VRAM of the region, rounded up so that it always
> exceeds the VRAM, handed out in whole allocations to the engines of the
> region.
>=20
> The part that spills to system memory is the planned allocation of a regi=
on
> minus its available VRAM. Skip before forking if MemAvailable is less tha=
n 1.5
> times that, rather than letting the OOM killer take the machine down.
>=20
> The evict subtests size their allocations from the CPU visible VRAM, whic=
h only
> forces an eviction if all the VRAM is CPU visible. The system allocator c=
an also
> use the VRAM that the CPU cannot see, so with a small BAR the allocations
> may fit in the VRAM and the test passes without any eviction. Skip evict-=
* and
> processes-evict-* in that case.
>=20
> Move igt_require_mem_kb() up so that it can be used here, no functional
> change.
>=20
> Signed-off-by: Zongyao Bai <zongyao.bai@intel.com>
> ---
>  tests/intel/xe_exec_system_allocator.c | 172 +++++++++++++++++++------
>  1 file changed, 133 insertions(+), 39 deletions(-)
>=20
> diff --git a/tests/intel/xe_exec_system_allocator.c
> b/tests/intel/xe_exec_system_allocator.c
> index 55e06aa2a..6d5dcfbbb 100644
> --- a/tests/intel/xe_exec_system_allocator.c
> +++ b/tests/intel/xe_exec_system_allocator.c
> @@ -183,6 +183,7 @@ static void signal_pdata(struct process_data *pdata)
>  #define CPU_FAULT_THREADS	(0x1 << 2)
>  #define CPU_FAULT_PROCESS	(0x1 << 3)
>  #define CPU_FAULT_SAME_PAGE	(0x1 << 4)
> +#define EVICT			(0x1 << 5)
>=20
>  static void process_check(void *ptr, uint64_t alloc_size, uint64_t strid=
e,
>  			  unsigned int flags)
> @@ -586,13 +587,11 @@ static void __aligned_partial_free(struct
> aligned_alloc_type  *aligned_alloc_typ
>   */
>=20
>  static void
> -many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
> -	    uint64_t total_alloc, uint64_t alloc_size, uint64_t stride,
> -	    pthread_barrier_t *barrier, unsigned int flags)
> +__many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
> +	      int num_allocs, uint64_t alloc_size, uint64_t stride,
> +	      pthread_barrier_t *barrier, unsigned int flags)
>  {
>  	uint32_t vm, exec_queue;
> -	int num_allocs =3D flags & BENCHMARK ? 1 :
> -		(9 * (total_alloc / alloc_size)) / 8;
>  	struct aligned_alloc_type *allocs;
>  	uint32_t *bos =3D NULL;
>  	struct timespec tv =3D {};
> @@ -679,8 +678,38 @@ many_allocs(int fd, struct
> drm_xe_engine_class_instance *eci,
>  	xe_vm_destroy(fd, vm);
>  }
>=20
> +/*
> + * The evict subtests size their allocations from the CPU visible VRAM,
> +which
> + * only forces an eviction if all the VRAM is CPU visible.  With a
> +small BAR the
> + * system allocator is free to use the VRAM that the CPU cannot see, so
> +the
> + * allocations may fit in the VRAM and nothing gets evicted.
> + */
> +static void evict_require_full_bar(int fd, int gt) {
> +	uint64_t visible =3D xe_visible_vram_size(fd, gt);
> +	uint64_t total =3D xe_vram_size(fd, gt);
> +
> +	igt_skip_on_f(visible < total,
> +		      "Small BAR: %" PRIu64 " of %" PRIu64
> +		      " MiB of VRAM CPU visible\n", visible >> 20, total >> 20); }
> +
> +static void
> +many_allocs(int fd, struct drm_xe_engine_class_instance *eci,
> +	    uint64_t total_alloc, uint64_t alloc_size, uint64_t stride,
> +	    pthread_barrier_t *barrier, unsigned int flags) {
> +	int num_allocs =3D flags & BENCHMARK ? 1 :
> +		(9 * (total_alloc / alloc_size)) / 8;
> +
> +	if (flags & EVICT)
> +		evict_require_full_bar(fd, eci->gt_id);
> +
> +	__many_allocs(fd, eci, num_allocs, alloc_size, stride, barrier,
> +flags); }
> +
>  static void process_evict(struct drm_xe_engine_class_instance *hwe,
> -			  uint64_t total_alloc, uint64_t alloc_size,
> +			  int num_allocs, uint64_t alloc_size,
>  			  uint64_t stride, unsigned int flags)  {
>  	struct process_data *pdata;
> @@ -693,42 +722,125 @@ static void process_evict(struct
> drm_xe_engine_class_instance *hwe,
>  	wait_pdata(pdata);
>=20
>  	fd =3D drm_open_driver(DRIVER_XE);
> -	many_allocs(fd, hwe, total_alloc, alloc_size, stride, &pdata->barrier,
> -		    flags);
> +	__many_allocs(fd, hwe, num_allocs, alloc_size, stride, &pdata-
> >barrier,
> +		      flags);
>  	drm_close_driver(fd);
>=20
>  	close(map_fd);
>  	munmap(pdata, sizeof(*pdata));
>  }
>=20
> +/**
> + * igt_require_mem_kb:
> + * @needed_kb: minimum required free memory in kB
> + *
> + * Skip the test if MemAvailable is below @needed_kb.  Used to avoid
> +OOM
> + * kills in memory-hungry multi-process subtests.
> + */
> +static void igt_require_mem_kb(uint64_t needed_kb) {
> +	/* igt_get_meminfo() returns bytes; convert to kB for comparison */
> +	uint64_t avail_kb =3D igt_get_meminfo("MemAvailable") >> 10;
> +
> +	igt_skip_on_f(avail_kb < needed_kb,
> +		      "Not enough memory: need %" PRIu64
> +		      " kB, have %" PRIu64 " kB\n",
> +		      needed_kb, avail_kb);
> +}
> +
> +/*
> + * Several GTs can share one VRAM region (e.g. the two GTs of a tile),
> +so the
> + * VRAM has to be divided between all engines using the same region,
> +not only
> + * between the engines of a single GT.
> + *
> + * The allocations are planned per region: 9/8 of the VRAM, rounded up
> +so that
> + * the total always exceeds the VRAM, handed out in whole allocations
> +to the
> + * engines of the region.  Dividing per engine first would round down
> +once per
> + * engine and could leave the total below the size of the VRAM.
> + */
> +struct evict_plan {
> +	int n_allocs;		/* allocations of this engine */
> +	int region_allocs;	/* allocations of all engines of the region */
> +	bool first;		/* first engine of the region */
> +};
> +
> +static struct evict_plan
> +get_evict_plan(int fd, struct drm_xe_engine_class_instance *eci,
> +	       uint64_t alloc_size)
> +{
> +	struct drm_xe_engine_class_instance *hwe;
> +	uint64_t region =3D vram_memory(fd, eci->gt_id);
> +	uint64_t chunks =3D DIV_ROUND_UP(xe_visible_vram_size(fd, eci-
> >gt_id),
> +				       alloc_size);
> +	struct evict_plan plan;
> +	int n_engine =3D 0, idx =3D 0;
> +
> +	xe_for_each_engine(fd, hwe) {
> +		if (vram_memory(fd, hwe->gt_id) !=3D region)
> +			continue;
> +		if (hwe =3D=3D eci)
> +			idx =3D n_engine;
> +		n_engine++;
> +	}
> +
> +	plan.region_allocs =3D DIV_ROUND_UP(9 * chunks, 8);
> +	plan.n_allocs =3D plan.region_allocs / n_engine +
> +		(idx < plan.region_allocs % n_engine);
> +	plan.first =3D !idx;
> +
> +	return plan;
> +}
> +
>  static void
>  processes_evict(int fd, uint64_t alloc_size, uint64_t stride,
>  		unsigned int flags)
>  {
>  	struct drm_xe_engine_class_instance *hwe;
>  	struct process_data *pdata;
> -	int n_engine_gt[2] =3D { 0, 0 }, n_engine =3D 0;
> +	uint64_t overflow =3D 0;
> +	int n_engine =3D 0;
>  	int map_fd;
>=20
> +	/*
> +	 * Each region allocates more than its available VRAM, the rest has to
> +	 * be evicted to system memory.  Skip before forking if that does not
> +	 * fit, as igt_skip() cannot be used from the forked children and the
> +	 * OOM killer would otherwise hit the whole system.  Ask for 50% on
> top
> +	 * of the overflow for page tables, struct pages of the device private
> +	 * memory and the processes.
> +	 */
> +	xe_for_each_engine(fd, hwe) {
> +		struct evict_plan plan;
> +		uint64_t planned, avail;
> +
> +		evict_require_full_bar(fd, hwe->gt_id);
> +		plan =3D get_evict_plan(fd, hwe, alloc_size);
> +		n_engine++;
> +		if (!plan.first)
> +			continue;
> +
> +		planned =3D (uint64_t)plan.region_allocs * alloc_size;
> +		avail =3D xe_visible_available_vram_size(fd, hwe->gt_id);
> +		igt_debug("GT%d region: %d allocations of %" PRIu64
> +			  " bytes, %" PRIu64 " bytes of VRAM available\n",
> +			  hwe->gt_id, plan.region_allocs, alloc_size, avail);
> +		if (planned > avail)
> +			overflow +=3D planned - avail;
> +	}
> +	igt_require_mem_kb((overflow + overflow / 2) >> 10);
> +
>  	map_fd =3D open(sync_file, O_RDWR | O_CREAT, 0x666);
>  	posix_fallocate(map_fd, 0, sizeof(*pdata));
>  	pdata =3D mmap(NULL, sizeof(*pdata), PROT_READ |
>  		     PROT_WRITE, MAP_SHARED, map_fd, 0);
>=20
> -	xe_for_each_engine(fd, hwe) {
> -		igt_assert(hwe->gt_id < 2);
> -		n_engine_gt[hwe->gt_id]++;
> -		n_engine++;
> -	}
> -
>  	init_pdata(pdata, n_engine);
>=20
>  	xe_for_each_engine(fd, hwe) {
> +		int n_allocs =3D get_evict_plan(fd, hwe, alloc_size).n_allocs;
> +
>  		igt_fork(child, 1)
> -			process_evict(hwe,
> -				      xe_visible_vram_size(fd, hwe->gt_id) /
> -				      n_engine_gt[hwe->gt_id], alloc_size,
> -				      stride, flags);
> +			process_evict(hwe, n_allocs, alloc_size, stride, flags);
>  	}
>=20
>  	signal_pdata(pdata);
> @@ -1177,24 +1289,6 @@ static void igt_require_hugepages(void)
>  		      "No huge pages available!\n");
>  }
>=20
> -/**
> - * igt_require_mem_kb:
> - * @needed_kb: minimum required free memory in kB
> - *
> - * Skip the test if MemAvailable is below @needed_kb.  Used to avoid OOM
> - * kills in memory-hungry multi-process subtests (MMAP|NEW without
> FREE).
> - */
> -static void igt_require_mem_kb(uint64_t needed_kb) -{
> -	/* igt_get_meminfo() returns bytes; convert to kB for comparison */
> -	uint64_t avail_kb =3D igt_get_meminfo("MemAvailable") >> 10;
> -
> -	igt_skip_on_f(avail_kb < needed_kb,
> -		      "Not enough memory: need %" PRIu64
> -		      " kB, have %" PRIu64 " kB\n",
> -		      needed_kb, avail_kb);
> -}
> -
>  static void
>  madvise_swizzle_op_exec(int fd, uint32_t vm, struct test_exec_data *data=
,
>  			size_t bo_size, uint64_t addr, int index) @@ -2590,8
> +2684,8 @@ int igt_main()
>  		{ NULL },
>  	};
>  	const struct section esections[] =3D {
> -		{ "malloc", 0 },
> -		{ "malloc-mix-bo", MIX_BO_ALLOC },
> +		{ "malloc", EVICT },
> +		{ "malloc-mix-bo", EVICT | MIX_BO_ALLOC },
>  		{ NULL },
>  	};
>  	const struct section msections[] =3D {
> --
> 2.43.0

