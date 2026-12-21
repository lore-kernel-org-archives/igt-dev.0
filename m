Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC67606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 16:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LPvoDwsH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7141810EC1A;
	Mon, 21 Dec 2026 16:33:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47C8210F681
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 16:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797870710; x=1829406710;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=8c3t6UE5cAJaqwNtOcaehqVcNvUW69uYZXPNK8uMadU=;
 b=LPvoDwsHgby5/ssEmdtaqWbnnRwmslg+KGxVydnSVSxSoNGFTKkV4lug
 CNKYvhud4ST4vs4Iwfn+ptEZB32oGO6y6VaPTMiEWa9A+OkUCMsOk/vyq
 Y9AHHwmPQSNn6Jo4vwMmPEi/r6+O6eZo1VbTSZRB1EEKsw4aog6vmuDbJ
 s4brQW4lRDKq3rkKc6jZ8yJsYYoKQHhstklDPzXKfefxVQb4tWuHl/rti
 qkIz/NnfqhfoiGv5uJ+6oXNr9OMe9KSdkhik6x1Asy98nLB3dFA5wGeyn
 Rypf1PPZWZ5uNc24ctgbvzdopNrQqEo80OhVejalISzUKGmVukqe7Z4UC g==;
X-CSE-ConnectionGUID: aw0yz8uDReaFtmRMsjxZOA==
X-CSE-MsgGUID: uvUnB26eTPGU7Km8JliwSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6957044"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6957044"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:31:50 -0800
X-CSE-ConnectionGUID: YIzTutgXSTG1Y8Q+n1G4QA==
X-CSE-MsgGUID: NnYsuePETqiDyXtvcEPmKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18498917"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 08:31:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 08:31:49 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 08:31:49 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.52) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 08:31:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WRsAl5JJdfnaM6mycVvSkAr1Fhw3fRwOwY4VgwAONqDlD4YZTwfDWHKv13mNn+jdpTlqensIvyhYz7YwoDPXoomdY7+TjGjWprNGBJzVoVdZUCf9KfLnMdLGfdLokmyi9cema1g1/PccP7vz9Z7Lzu1PyhdaXdUQXsEvw4/HL76CtSaXq2+v3/81fbRbyrYP8pg2IoIkFSxgV/+xSpSmWsXLiHY4nkXg2geQ22VrKrOgLB4C2KQqWr60K/d/FajLJY/1Vmvo7OdbZnrXpUyzzf6R5gfZZxe3I3IoeYDNE1t7as+8d5E9WwKC6MvTHZSJAFpsRwdtGoRehsn2pitURw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8c3t6UE5cAJaqwNtOcaehqVcNvUW69uYZXPNK8uMadU=;
 b=M9YwewXgN0emhfoq9Ym3t6wcwHMC7BYWZjiNBmuKEcU8bjbXHG+srrdV4W+CoAeEUypcUSYzpevF+BlywLBUMVyNekVZsf7QQeKQ6YjOiKV3ddRf3ZB5MLDDqPbDT9DxdzcFM+GjJsALjLTK3ucdR2Xa4QpNlEGtt3Pz/KxC6cTJ0IOLF6INun68eKjJBtJjd9Bn0dNUUgQDeXVeh6rCd/Uty4Dli9brdftalTPh4DdQBBUl5xVd4RbhBYTnKFUZEoOoi60ojI8FDrgws38YwVNOgMswCCB0mTOTi9P2WQPMnnrNkGABLv1CD3irh+5YV90+HIlTRbRyJ0ajFIGJkA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA1PR11MB8175.namprd11.prod.outlook.com (2603:10b6:208:44f::12)
 by CO1PR11MB5107.namprd11.prod.outlook.com (2603:10b6:303:97::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 16:31:45 +0000
Received: from IA1PR11MB8175.namprd11.prod.outlook.com
 ([fe80::54ac:6bdb:ce41:3768]) by IA1PR11MB8175.namprd11.prod.outlook.com
 ([fe80::54ac:6bdb:ce41:3768%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 16:31:45 +0000
From: "S R, Avandhica" <avandhica.s.r@intel.com>
To: "B, Jeevan" <jeevan.b@intel.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>
CC: "S, Sowmiya" <sowmiya.s@intel.com>
Subject: RE: [PATCH i-g-t v1] tests/intel/kms_pm_dc: Addition of FBC and DC
 states concurrency subtest
Thread-Topic: [PATCH i-g-t v1] tests/intel/kms_pm_dc: Addition of FBC and DC
 states concurrency subtest
Thread-Index: AQHdkFsq5B4C6UOokUWTnbwMUOBWCbdno9oAgAAMQiA=
Date: Mon, 21 Dec 2026 16:31:45 +0000
Message-ID: <IA1PR11MB8175959A767A4FAA99B3777CB1592@IA1PR11MB8175.namprd11.prod.outlook.com>
References: <20261220082051.1135944-1-avandhica.s.r@intel.com>
 <DM4PR11MB5325FAA4ECE0B08FE913020790592@DM4PR11MB5325.namprd11.prod.outlook.com>
In-Reply-To: <DM4PR11MB5325FAA4ECE0B08FE913020790592@DM4PR11MB5325.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR11MB8175:EE_|CO1PR11MB5107:EE_
x-ms-office365-filtering-correlation-id: 1180eada-da6b-4fcf-22e6-08df5f7fe754
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|3023799007|22082099003|18002099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261026121527099003|261021123027099003|261102123227099003|261009223027099003|38070700021|10067099003;
x-microsoft-antispam-message-info: iRavL3cx4NRbTZaq02GLDp5gRgWVAoatePrfMAnB7yZ105zGnc8lbUkpByX3Y8CZmcsP+vbBtvMQzqeK5hUielr6FMCssih6j64OAqcmQ1obeIydIQ249Pgu7AMsUx6FRsVVpaIbDURAaP6941Z5tPsViUQSjylTyom3mUfNVvJG1Tqu3UbSRUpsx3b3Sp+kc4Jhn+Itl+uDuaS7Fkkzu+OdCrVC6Q7T0deD5AewDndeIeN21ZVScKt6t4T7pkPmRbvHEcjyZDXaHW90tIOhGt01fB9n2mCbRtg2/Rq5aenaHqkdLT5CGmTUhqm2dxIcc1Nx8enyyG4kklU2nOGxSxHaykQMbRKGQVHSyIand8d3fCj02viJcrVYBV9kMVfXR3NcKWzyHO6sA+zqB9urSUSBYiZNXZR2ZUTl3M/NgNZk7A94dby7Luwuo/5xJ4EJP7FYHH+X8tF77r+DgBCXmwFrvvxRrSVs3OJqI2gHTTi5wjsnvamE+OApwG38yl1yyzKAI5rbfyt+70KWA6f6x0Zk+KJcxeN4/Ig9XpTjxgAcxGqgDkEtifarTfKn0RPJwjvy2/qXx+uuv0iDN7Crd/jnqHDv5BJJyy8w63I6wGwpM5AkHTZaZaF2dzbHvu/38m7zT5+gG8AiOW0wb+fMD/c0n604Zly9j66OKXjLkO9uBozX3wqyP1Y7uu86TQYXy2vpzFwIsY0utEhScGkRQHVIR7D4lqYquh2ovyWHMVo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB8175.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261102123227099003)(261009223027099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?AuUBfWdjxf9Ok1Zc47MQt2rAcd42VFOK+6GiC/wlD2oloHzf8e2jkL8y1Guy?=
 =?us-ascii?Q?Y2c1aVXFNIslnr/veuC7uVWDYNYqV5VwN48ZxCPwHIR85pz+SeA8BoBNuXR3?=
 =?us-ascii?Q?ZmJymlpy6etBQSOwX11jnBZD18X2zpKdYt8AoYi8juxQe6hVJhLgxxpDC726?=
 =?us-ascii?Q?u9yvLYZjh79jK/TBfCVy4uXyTUv1bdKl2joXCuqvlTag9024NkSgF3711MF/?=
 =?us-ascii?Q?RlMsBu+ABR8POE0GNHuD3onS3E/PzW42UsyhJ27dneZMPYBWplrolTglyPlK?=
 =?us-ascii?Q?5toQ/Qhmr8qWgIx728/dDWZ76Hb2Rl12m+lX+QbJH6BON9JLT+1dBj5wz8k3?=
 =?us-ascii?Q?yyInOj+9tWhMb1Z7MmmrblyYBOu4txx5/6A9Hu1MeIkrjQnlSTv4KiuyFOdI?=
 =?us-ascii?Q?/McXPflXNrJlV1d3enf7QLmQKxm44UFF0hyE7TRCwNwuLERZ2YkNv1hKyZ3e?=
 =?us-ascii?Q?SsJNCnksjPjqyfcG/XHmMzXSS6ncAxpWZPvtAGQ4BqUJaa818Y1mW1Cg1rak?=
 =?us-ascii?Q?TQXTxMdCrScFPtZIrbwm2emce/GOHC/FxgjAWYsE9LxphvhzCSGOB+kyWCOG?=
 =?us-ascii?Q?Xzs4hxB7NvwjM9sM9PUqL4MyF6sTxOt3voEmbyGBJZCFV9wQyyVxBWoIS6MJ?=
 =?us-ascii?Q?p/H6XNPB615V4I1/ySrghf4hP4Zl5Cebnbz5/OvFcw9dH6hDnl/A4Np4wdhH?=
 =?us-ascii?Q?NCmykh/6Fr3II+1QgMT7j2iIZUBUP3NNGLUeS9Yu0T43j9AbknL3R3YGDFU0?=
 =?us-ascii?Q?kGB1oSMI/ZAqS7hYaRc/yTKefrT7Z+Ag9QZoNsNIIzXrgL5CjvG0kI3c0XmF?=
 =?us-ascii?Q?BnVCDnd9YlGO2FV2DrkrB3BezEKjXF56k2YB1+5HEyfj+X0rbTIVbkBO1FYi?=
 =?us-ascii?Q?1d3dVRoHg7LxgmXen7VJ8Orrx4O+PuqnZPLajIngKEfuXI+yO6ss72yjXgen?=
 =?us-ascii?Q?e1hEccUelTreekGN7S+ZFbJQZQsDdmDpiJc+qDEtuI/7EkJoclI03RSWhJSq?=
 =?us-ascii?Q?PTqFDA57LHSZT5B8ZC7igaJ0myur2Yk+Nsj4DhLAZfydS59rayjrfVbaQJb4?=
 =?us-ascii?Q?0We0pZmUSu8U1X9eheY1SARKb35R2gI8BpYqqWt/hlgIl2i+rEi63NXylK7T?=
 =?us-ascii?Q?BDso2NR0g7D8uAsbsdLiZVILR9/8LIy0PU57+TJCbFBi0ZGJNQphbAbVJxm3?=
 =?us-ascii?Q?JXWAKr/57cJIKUAGoPiTwT7gseb9GWTkO4NjwHGBN0o8GYHT3qVqFzt40pjE?=
 =?us-ascii?Q?3qWGv5T6FhZhpRLLSqG5RDw2EWR4JFn/NvvpzActJ7ZeKxXRxIjjHgSfE3y9?=
 =?us-ascii?Q?os+Tlk6LBMHrxDJBUU5IQN6Y/uwTgSCuZVfwNMMasd8JbznkWAYddjR4l3n0?=
 =?us-ascii?Q?uQaK7o3WLEoVYZ0UbJ0Cgvewj0SgmnQ+taqnxUA8u3YMp55nYBa2ODKvo1Xm?=
 =?us-ascii?Q?iYbgX80HCF9phaHTNWMVwmPjb24MAjktbk4NNNg6p4I8h11gcdqYDTNDbuBd?=
 =?us-ascii?Q?tqcIFWB6ygG9Jcj6cBX45otdnZD5MhO6Js4/g2q1EmBfxWTFIaB3g4S/njJR?=
 =?us-ascii?Q?nrhiCDU2eHPjOVl2bzCFd79Yu87JRE9ucGjjMYLaj3KwQeeK+DjXrVb56qv/?=
 =?us-ascii?Q?9SqH1tgLcm6RhPW3vyZKOEOMLOIA/Tv1aI++nDE2fsSMEewtmVEv6V+eFxB3?=
 =?us-ascii?Q?dWJH5w+yCWLHt7/yGxgiH2fXMBmKf0CT1ybT3XsviWoZULe2B1SLM6KEIB/G?=
 =?us-ascii?Q?d3W9Nvj9qg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: I26H6cUI5jHCTctHE6OXshAy28ceA1peOUaiUwkjSs2D3p4eU9yq8w+kxZn88b2tdftdijajLUL5ucR3lsBe6VPywPGBG8PYjKeHdYjsRRHrYKcO50sJACZeERqVq65CH3rZoIqkxIVHATxHlm7ASiqslADAUOyK5XCnQ/83M8O8DvpV5TX9U86yYcxnJMWU7haepNxqFyDQ2bRhSwk+2ySLwpRRBTx58IxD+n1plAtOONaP9xBjCEOyig6Tk0QQQUS48tmnokQiemGnFAGyhlIRUK32yHSF481eHtoNzQoCkRv4cjjIPeH/UsZ3w8+PU/Ttk2zIQvgTYYajDKO6mg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB8175.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1180eada-da6b-4fcf-22e6-08df5f7fe754
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 16:31:45.5857 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ykdasH5eBO5W9YclUVqnGONM/k2H+sQUTsmMrcXgX104AemVt8kpgPjJRUVAOtd89/Qc2FdXn/BDzHEuRFxQSQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5107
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi jeevan,=20

thanks for the review.

> From: S R, Avandhica <avandhica.s.r@intel.com>
> Sent: Sunday, December 20, 2026 1:51 PM
> To: igt-dev@lists.freedesktop.org
> Cc: S, Sowmiya <sowmiya.s@intel.com>; S R, Avandhica=20
> <avandhica.s.r@intel.com>; B, Jeevan <jeevan.b@intel.com>
> Subject: [PATCH i-g-t v1] tests/intel/kms_pm_dc: Addition of FBC and=20
> DC states concurrency subtest
>=20
> Adding concurrent subtest of FBC and DC states. The new tests validate=20
> correct FBC behavior during DC state entry/exit, verify FBC=20
> functionality while the display engine is in low-power states, and=20
> exercise concurrent framebuffer activity with DC transitions. Negative=20
> tests are also added to ensure FBC does not incorrectly allow DC state en=
try under unsupported conditions.
>=20
All the new tests run with Panel Replay enabled (enable_fbc_mode() enables =
PR_MODE), so these are FBC + PR tests. Please say that in the commit messag=
e and the subtest descriptions. Also, there is only one negative test, and =
it is the existing pageflip negative test with FBC on, so "Negative tests .=
..
under unsupported conditions" overstates it.

yes,enabled PR to trigger the dc states, will reframe the commit message pr=
operly.

> Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
> ---
>  tests/intel/kms_pm_dc.c | 306
> +++++++++++++++++++++++++++++++++++++---
>  1 file changed, 284 insertions(+), 22 deletions(-)
>=20
> diff --git a/tests/intel/kms_pm_dc.c b/tests/intel/kms_pm_dc.c index=20
> 88e47c32a..49792c8ad 100644
> --- a/tests/intel/kms_pm_dc.c
> +++ b/tests/intel/kms_pm_dc.c
> @@ -47,6 +47,7 @@
>  #include "time.h"
>  #include "igt_pm.h"
>  #include "intel_common.h"
> +#include "i915/intel_fbc.h"
>=20
>  /**
>   * SUBTEST: dc3co-vpb-simulation
> @@ -101,6 +102,40 @@
>   *
>   * SUBTEST: dc5-psr-suspend-resume
>   * Description: This test validates DC5 state entry while PSR is=20
> active before and after a suspend/resume cycle
> + *
> + * SUBTEST: dc3co-vpb-simulation-fbc
> + * Description: Make sure that system enters DC3CO when FBC is active an=
d
> + *              system is in SLEEP state
> + *
> + * SUBTEST: dc3co-framedrop-check-fbc
> + * Description: Verify that DC3CO entry does not cause frame drops=20
> + and
> successfully
> + *              enters the power state when FBC is active
> + *
> + * SUBTEST: dc3co-after-dc6-fbc
> + * Description: Verify DC3CO entry is still functional after a DC6 entry=
 and
> + *              exit cycle, ensuring DC3CO is not broken by deeper power=
 state
> + *              transitions when FBC is active.
> + *
> + * SUBTEST: dc3co-vpb-framegap-fbc
> + * Description: Validate DC3CO counter increments before and after a=20
> + delay
> greater
> + *              than 6 frame gaps during video-like load with FBC active=
.
> + *
> + * SUBTEST: dc5-fbc
> + * Description: This test validates display engine entry to DC5 state=20
> + while FBC is active
> + *
> + * SUBTEST: dc6-fbc
> + * Description: This test validates display engine entry to DC6 state=20
> + while FBC is active
> + *
> + * SUBTEST: dc5-retention-flops-fbc
> + * Description: This test validates display engine entry to DC5 state=20
> + while FBC is active on Pipe B
> + *
> + * SUBTEST: dc5-pageflip-negative-fbc
> + * Description: This test validates that DC5 entry should not occur duri=
ng
> + *              continuous page-flips while FBC is active
> + *
> + * SUBTEST: dc5-fbc-suspend-resume
> + * Description: This test validates DC5 state entry while FBC is active =
before
> + *              and after a suspend/resume cycle
>   */
>=20
>  #define PWR_DOMAIN_INFO "i915_power_domain_info"
> @@ -152,6 +187,25 @@ static const struct dc3co_test_case dc3co_cases[]=20
> =3D {
>=20
>  static void assert_dc_counter(data_t *data, int dc_flag, uint32_t=20
> prev_dc_count);
>=20
> +static void enable_fbc_mode(data_t *data) {
> +	igt_require_f(psr_sink_support(data->drm_fd, data->debugfs_fd,
> +				       PR_MODE, NULL),
> +		      "Sink does not support Panel Replay\n");
> +	igt_require_f(intel_fbc_supported_for_psr_mode(&data->display,
> PR_MODE),
> +		      "FBC + Panel Replay not supported on this platform\n");
> +
intel_fbc_supported_for_psr_mode() always returns true for PR_MODE, so this=
 require never skips.

this is just incase if a panel is not pr supported.

> +	data->op_psr_mode =3D PR_MODE;
> +	psr_enable(data->drm_fd, data->debugfs_fd, PR_MODE, NULL);
> +	intel_fbc_enable(&data->display);
> +}
> +
setup_fbc() calls intel_fbc_enable() again, and setup_dc3co_fbc() calls
  psr_enable() again. Please enable each of them in one place only.

this i'll change it,making enable in one place.

> +static void disable_psr_fbc(data_t *data) {
> +	psr_disable(data->drm_fd, data->debugfs_fd, NULL);
> +	intel_fbc_disable(&data->display);
> +}
> +
>  static void set_output_on_pipe_b(data_t *data)  {
>  	igt_display_t *display =3D &data->display; @@ -177,7 +231,7 @@ static=20
> void set_output_on_pipe_b(data_t *data)
>  	}
>  }
>=20
> -static void setup_output(data_t *data)
> +static void setup_output(data_t *data, int choice)

An int "choice" passed as 0/1 doesn't say what it selects. It also isn't ne=
eded, see below.

>  {
>  	int disp_ver =3D intel_display_ver(data->devid);
>  	igt_display_t *display =3D &data->display; @@ -202,9 +256,14 @@ static=
=20
> void setup_output(data_t *data)
>  		if (c->connector_type !=3D DRM_MODE_CONNECTOR_eDP)
>  			continue;
>=20
> -		if (!psr_sink_support(data->drm_fd, data->debugfs_fd,
> -				      data->op_psr_mode, output))
> -			continue;
> +		if (choice) {
> +			if (!psr_sink_support(data->drm_fd, data-
> >debugfs_fd,
> +					      data->op_psr_mode, output))
> +				continue;
> +		} else {
> +			if (!intel_fbc_supported(crtc))
> +				continue;
> +		}
>=20

The FBC tests also enable Panel Replay, but this path drops the PR sink che=
ck, so it can pick an eDP that doesn't support PR. Please keep the
psr_sink_support() check for all tests and add the FBC check on top (e.g.
a bool data->fbc set by the FBC subtests). Then the extra parameter goes aw=
ay.

yeah i understood ur point, ill change this.

>  		igt_output_set_crtc(output, crtc);
>  		data->output =3D output;
> @@ -219,7 +278,7 @@ static void display_fini(data_t *data)
>  	igt_display_fini(&data->display);
>  }
>=20
> -static void cleanup_dc_psr(data_t *data)
> +static void cleanup_dc_fbs(data_t *data)
>  {
This rename isn't related to the patch, and "fbs" reads like a typo for "fb=
c". Please drop it.

i renamed it because of reusing it for fbc related subtest also, calling a =
fn with name cleanup_dc_psr would be bring wrong perspective=20
>  	igt_plane_t *primary;
>=20
> @@ -385,10 +444,25 @@ static void setup_dc3co(data_t *data)
>  		      data->op_psr_mode =3D=3D PSR_MODE_2 ? "PSR2" : "Panel Replay"); =
=20
> }
>=20

> +static void setup_fbc(data_t *data)
> +{
> +	intel_fbc_enable(&data->display);
> +
> 	igt_require_f(intel_fbc_wait_until_enabled(igt_output_get_driving_crt
> c(data->output)),
> +		      "fbc is not enabled\n");
The test has already checked that FBC is supported. If FBC still doesn't en=
able here, that's a failure, not a skip. igt_assert_f?

yeah this is repetitive, will change as said before.

> +	igt_require_f(psr_wait_entry(data->debugfs_fd, PR_MODE, data-
> >output),
> +		      "Panel Replay is not enabled\n"); }
> +
> +static void setup_dc3co_fbc(data_t *data) {
> +	psr_enable(data->drm_fd, data->debugfs_fd, PR_MODE, data-
> >output);
> +	setup_fbc(data);
> +}
> +
>  static void test_dc3co_vpb_simulation(data_t *data)  {
>  	igt_require_dc_counter(data->debugfs_fd,
> IGT_INTEL_CHECK_DC3CO);
> -	setup_output(data);
> +	setup_output(data, 1);
>  	setup_videoplayback(data);
>  	commit_initial_dc3co_frame(data);
>  	setup_dc3co(data);
> @@ -396,6 +470,20 @@ static void test_dc3co_vpb_simulation(data_t
> *data)
>  	cleanup_dc3co_fbs(data);
>  }
>=20
> +static void test_dc3co_vpb_simulation_fbc(data_t *data) {
> +	igt_require_dc_counter(data->debugfs_fd,
> IGT_INTEL_CHECK_DC3CO);
> +	setup_output(data, 0);
> +	igt_require_f(intel_display_ver(data->devid) >=3D 35,
> +		      "Platform does not support DC3CO with fbc\n");

Please check the display version first, before setup_output().

yeah sure, will change it.
> +	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data-
> >output)));

setup_output() has already filtered on intel_fbc_supported(). If it found n=
o output, data->output is NULL (or left over from the previous subtest), an=
d igt_output_get_driving_crtc() then dereferences NULL. Please clear
data->output and igt_require(data->output) after setup_output().

> +	setup_videoplayback(data);
> +	commit_initial_dc3co_frame(data);
> +	setup_dc3co_fbc(data);
> +	check_dc3co_with_videoplayback_like_load(data);
> +	cleanup_dc3co_fbs(data);
> +}
> +
>  struct dc3co_flip {
>  	bool done;
>  	unsigned int seq;
> @@ -504,7 +592,7 @@ static void detect_dc3co_framedrop(data_t *data)=20
> static void test_dc3co_framedrop(data_t *data)  {
>  	igt_require_dc_counter(data->debugfs_fd,
> IGT_INTEL_CHECK_DC3CO);
> -	setup_output(data);
> +	setup_output(data, 1);
>  	setup_videoplayback(data);
>  	commit_initial_dc3co_frame(data);
>  	setup_dc3co(data);
> @@ -512,6 +600,20 @@ static void test_dc3co_framedrop(data_t *data)
>  	cleanup_dc3co_fbs(data);
>  }
This is test_dc3co_vpb_simulation() with only setup_dc3co() swapped out.
The same goes for the framedrop, after-dc6 and framegap variants below.
The DC3CO tests are already table driven, so please add an fbc flag to stru=
ct dc3co_test_case, e.g.

        { PR_MODE, DRM_FORMAT_XRGB8888, "pr-xrgb8888-fbc", true },

and branch in setup_dc3co(). That removes all four copied functions and fou=
r subtests.


>=20
> +static void test_dc3co_framedrop_fbc(data_t *data) {
> +	igt_require_dc_counter(data->debugfs_fd,
> IGT_INTEL_CHECK_DC3CO);
> +	setup_output(data, 0);

The other three dc3co FBC tests check display ver >=3D 35 here, but this on=
e checks it in the subtest body instead. Please make them consistent.

> +	igt_require_f(intel_display_ver(data->devid) >=3D 35,
> +		      "Platform does not support DC3CO with fbc\n");
> +	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data-
> >output)));
> +	setup_videoplayback(data);
> +	commit_initial_dc3co_frame(data);
> +	setup_dc3co_fbc(data);
> +	detect_dc3co_framedrop(data);
> +	cleanup_dc3co_fbs(data);
> +}
> +
>  static void check_dc3co_with_framegap_load(data_t *data)  {
>  	igt_plane_t *primary;
> @@ -562,7 +664,7 @@ static void check_dc3co_with_framegap_load(data_t
> *data)  static void test_dc3co_vpb_framegap(data_t *data)  {
>  	igt_require_dc_counter(data->debugfs_fd,
> IGT_INTEL_CHECK_DC3CO);
> -	setup_output(data);
> +	setup_output(data, 1);
>  	setup_videoplayback(data);
>  	commit_initial_dc3co_frame(data);
>  	setup_dc3co(data);
> @@ -570,6 +672,18 @@ static void test_dc3co_vpb_framegap(data_t *data)
>  	cleanup_dc3co_fbs(data);
>  }
>=20
> +static void test_dc3co_vpb_framegap_fbc(data_t *data) {
> +	igt_require_dc_counter(data->debugfs_fd,
> IGT_INTEL_CHECK_DC3CO);
> +	setup_output(data, 0);
> +	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data-
> >output)));
> +	setup_videoplayback(data);
> +	commit_initial_dc3co_frame(data);
> +	setup_dc3co_fbc(data);
> +	check_dc3co_with_framegap_load(data);
> +	cleanup_dc3co_fbs(data);
> +}
> +
>  static void test_dc5_retention_flops(data_t *data, int dc_flag)  {
>  	uint32_t dc_counter_before_psr;
> @@ -580,7 +694,23 @@ static void test_dc5_retention_flops(data_t=20
> *data, int dc_flag)
>  	setup_primary(data);
>  	igt_assert(psr_wait_entry(data->debugfs_fd, data->op_psr_mode,
> data->output));
>  	assert_dc_counter(data, dc_flag, dc_counter_before_psr);
> -	cleanup_dc_psr(data);
> +	cleanup_dc_fbs(data);
> +}
> +
> +static void test_dc5_retention_flops_fbc(data_t *data, int dc_flag) {
> +	uint32_t dc_counter_before_fbc;
> +
> +	set_output_on_pipe_b(data);
> +	igt_assert_f(data->output, "data->output is NULL after
> set_output_on_pipe_b\n");

set_output_on_pipe_b() doesn't reset data->output. If there's no eDP on pip=
e B, data->output still holds the previous subtest's output, this check pas=
ses, and the test runs on the wrong pipe. Please set data->output =3D NULL =
first, and use igt_require: no eDP on pipe B is a skip, not a failure.

yeah will do it.

> +	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data-
> >output)));
> +	setup_primary(data);
> +	setup_fbc(data);
> +	igt_require(intel_fbc_is_enabled(igt_output_get_driving_crtc(data-
> >output), IGT_LOG_INFO));
setup_fbc() has already checked this.
> +	igt_require_dc_counter(data->debugfs_fd, dc_flag);
> +	dc_counter_before_fbc =3D igt_read_dc_counter(data->debugfs_fd,
> dc_flag);
> +	assert_dc_counter(data, dc_flag, dc_counter_before_fbc);
The counter is read after FBC and PR are already active, and setup_fbc() ha=
s already waited for PR entry. The display may already be in DC5, so
assert_dc_counter() waits for another increment that may never come, and th=
e test can fail spuriously. test_dc5_retention_flops() reads the counter be=
fore setup. Please do the same, and call igt_require_dc_counter() at the st=
art of the function.

yeah sure, will check on this.
> +	cleanup_dc_fbs(data);
>  }
>=20
>  static void test_dc_state_psr(data_t *data, int dc_flag) @@ -589,13=20
> +719,28 @@ static void test_dc_state_psr(data_t *data, int dc_flag)
>=20
>  	igt_require_dc_counter(data->debugfs_fd, dc_flag);
>  	dc_counter_before_psr =3D igt_read_dc_counter(data->debugfs_fd,
> dc_flag);
> -	setup_output(data);
> +	setup_output(data, 1);
>  	setup_primary(data);
>  	igt_require(!psr_disabled_check(data->debugfs_fd));
>  	igt_assert(psr_wait_entry(data->debugfs_fd, data->op_psr_mode,
> data->output));
>  	assert_dc_counter(data, dc_flag, dc_counter_before_psr);
>  	psr_sink_error_check(data->debugfs_fd, data->op_psr_mode, data-
> >output);
> -	cleanup_dc_psr(data);
> +	cleanup_dc_fbs(data);
> +}
> +
> +static void test_dc_state_fbc(data_t *data, int dc_flag) {
> +	uint32_t dc_counter_before_fbc;
> +
> +	igt_require_dc_counter(data->debugfs_fd, dc_flag);
> +	dc_counter_before_fbc =3D igt_read_dc_counter(data->debugfs_fd,
> dc_flag);
> +	setup_output(data, 0);
> +	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data-
> >output)));
> +	setup_primary(data);
> +	setup_fbc(data);
> +	igt_assert(intel_fbc_is_enabled(igt_output_get_driving_crtc(data-
> >output), IGT_LOG_INFO));
> +	assert_dc_counter(data, dc_flag, dc_counter_before_fbc);
> +	cleanup_dc_fbs(data);
>  }
>=20
>  static void cleanup_dc_dpms(data_t *data) @@ -776,7 +921,7 @@ static=20
> void test_dc3co_after_dc6(data_t *data)
>  	igt_require_dc_counter(data->debugfs_fd,
> IGT_INTEL_CHECK_DC3CO);
>  	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC6);
>=20
> -	setup_output(data);
> +	setup_output(data, 1);
>  	setup_videoplayback(data);
>  	commit_initial_dc3co_frame(data);
>  	setup_dc3co(data);
> @@ -785,6 +930,23 @@ static void test_dc3co_after_dc6(data_t *data)
>  	cleanup_dc3co_fbs(data);
>  }
>=20
> +static void test_dc3co_after_dc6_fbc(data_t *data) {
> +	igt_require_dc_counter(data->debugfs_fd,
> IGT_INTEL_CHECK_DC3CO);
> +	igt_require_dc_counter(data->debugfs_fd, IGT_INTEL_CHECK_DC6);
> +
> +	setup_output(data, 0);
> +	igt_require_f(intel_display_ver(data->devid) >=3D 35,
> +		      "Platform does not support DC3CO with fbc\n");
> +	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data-
> >output)));
> +	setup_videoplayback(data);
> +	commit_initial_dc3co_frame(data);
> +	setup_dc3co_fbc(data);
> +	test_dc_state_dpms(data, IGT_INTEL_CHECK_DC6);
> +	check_dc3co_with_videoplayback_like_load(data);
> +	cleanup_dc3co_fbs(data);
> +}
> +
>  static void test_deep_pkgc_state(data_t *data)  {
>  	unsigned int pre_val =3D 0, cur_val =3D 0; @@ -869,7 +1031,7 @@ static=
=20
> void test_deep_pkgc_state(data_t *data)
>  	igt_assert_f(pkgc_flag, "PKGC10 is not achieved.\n");  }
>=20
> -static void test_dc5_pageflip_negative(data_t *data, int dc_flag)
> +static void dc5_pageflip_loop(data_t *data, int dc_flag)
>  {
>  	igt_plane_t *primary;
>  	uint32_t dc5_prev_counter;
> @@ -877,16 +1039,8 @@ static void test_dc5_pageflip_negative(data_t=20
> *data, int dc_flag)
>  	bool flip =3D false;
>  	time_t start;
>=20
> -	igt_require_dc_counter(data->debugfs_fd, dc_flag);
> -
> -	setup_output(data);
> -	setup_videoplayback(data);
> -
>  	primary =3D igt_output_get_plane_type(data->output,
> -					     DRM_PLANE_TYPE_PRIMARY);
> -
> -	igt_plane_set_fb(primary, &data->fb_rgb);
> -	igt_display_commit(&data->display);
> +					    DRM_PLANE_TYPE_PRIMARY);
>=20
>  	dc5_prev_counter =3D igt_read_dc_counter(data->debugfs_fd, dc_flag);
>=20
> @@ -908,7 +1062,27 @@ static void test_dc5_pageflip_negative(data_t=20
> *data, int dc_flag)
>  		     "DC5 state incorrectly entered during continuous page-=20
> flips\n%s:\n%s\n",
>  		     PWR_DOMAIN_INFO, data->debugfs_dump =3D=20
> igt_sysfs_get(data->debugfs_fd,
>  		     PWR_DOMAIN_INFO));
> +}
> +
> +static void test_dc5_pageflip_negative(data_t *data, int dc_flag) {
> +	igt_require_dc_counter(data->debugfs_fd, dc_flag);
>=20
> +	setup_output(data, 1);
> +	setup_videoplayback(data);
> +	dc5_pageflip_loop(data, dc_flag);
> +	cleanup_dc3co_fbs(data);
> +}
> +
> +static void test_dc5_pageflip_negative_fbc(data_t *data, int dc_flag) {
> +	igt_require_dc_counter(data->debugfs_fd, dc_flag);
> +	setup_output(data, 0);
> +	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data-
> >output)));
> +	setup_videoplayback(data);
> +	commit_initial_dc3co_frame(data);
> +	setup_fbc(data);
> +	dc5_pageflip_loop(data, dc_flag);
>  	cleanup_dc3co_fbs(data);
>  }
>=20
> @@ -936,6 +1110,18 @@ static void test_dc5_psr_suspend_resume(data_t
> *data, int dc_flag)
>  	test_dc_state_psr(data, dc_flag);
>  }
>=20
> +static void test_dc5_fbc_suspend_resume(data_t *data, int dc_flag) {
> +	igt_info("Testing DC5 state before suspend\n");
> +	test_dc_state_fbc(data, dc_flag);
> +
> +	igt_info("Starting suspend/resume cycle\n");
> +	igt_system_suspend_autoresume(SUSPEND_STATE_MEM,
> SUSPEND_TEST_NONE);
> +
> +	igt_info("Testing DC5 state after resume\n");
> +	test_dc_state_fbc(data, dc_flag);
> +}
> +
>  static void kms_poll_state_restore(int sig)  {
>  	int sysfs_fd;
> @@ -980,6 +1166,7 @@ int igt_main()
>  		igt_require(igt_pm_dmc_loaded(data.debugfs_fd));
>  		igt_display_require(&data.display, data.drm_fd);
>  		igt_install_exit_handler(kms_poll_state_restore);
> +		disable_psr_fbc(&data);
>  	}
>=20
>  	igt_describe("In this test we make sure that system enters DC3CO "
> @@ -1172,6 +1359,81 @@ int igt_main()
>  		psr_disable(data.drm_fd, data.debugfs_fd, NULL);
>  	}
>=20
> +	igt_describe("In this test we make sure that system enters DC3CO "
> +		     "when FBC is active and system is in SLEEP state");
> +	igt_subtest("dc3co-vpb-simulation-fbc") {
> +		data.dc3co_fb_format =3D DRM_FORMAT_XRGB8888;
> +		enable_fbc_mode(&data);
> +		test_dc3co_vpb_simulation_fbc(&data);
> +	}
> +
> +	igt_describe("Validate that no frame drops occur during DC3CO entry
> "
> +		     "while alternating framebuffers with FBC active");
> +	igt_subtest("dc3co-framedrop-check-fbc") {
> +		data.dc3co_fb_format =3D DRM_FORMAT_XRGB8888;
> +		enable_fbc_mode(&data);
> +		test_dc3co_framedrop_fbc(&data);
> +	}
> +
> +	igt_describe("Verify DC3CO entry is still functional after a DC6 entry =
"
> +		     "and exit cycle with FBC active");
> +	igt_subtest("dc3co-after-dc6-fbc") {
> +		require_pc8_plus_residencies();
> +		data.dc3co_fb_format =3D DRM_FORMAT_XRGB8888;
> +		enable_fbc_mode(&data);
> +		test_dc3co_after_dc6_fbc(&data);
> +	}
> +
> +	igt_describe("Validate DC3CO counter increments before and after a
> delay "
> +		     "greater than 6 frame gaps during video-like load with FBC
> active");
> +	igt_subtest("dc3co-vpb-framegap-fbc") {
> +		require_pc8_plus_residencies();
> +		igt_require_f(intel_display_ver(data.devid) >=3D 35,
> +			      "Platform does not support DC3CO with fbc\n");
> +		data.dc3co_fb_format =3D DRM_FORMAT_XRGB8888;
> +		enable_fbc_mode(&data);
> +		test_dc3co_vpb_framegap_fbc(&data);
> +	}
> +
> +	igt_describe("This test validates display engine entry to DC5 state "
> +		     "while FBC is active");
> +	igt_subtest("dc5-fbc") {
> +		enable_fbc_mode(&data);
> +		test_dc_state_fbc(&data, IGT_INTEL_CHECK_DC5);
> +	}
> +
> +	igt_describe("This test validates display engine entry to DC6 state "
> +		     "while FBC is active");
> +	igt_subtest("dc6-fbc") {
> +		require_pc8_plus_residencies();
> +		enable_fbc_mode(&data);
> +		test_dc_state_fbc(&data, IGT_INTEL_CHECK_DC6);
> +	}
> +
> +	igt_describe("This test validates display engine entry to DC5 state "
> +		     "while FBC is active on Pipe B");
> +	igt_subtest("dc5-retention-flops-fbc") {
> +		igt_require_f(intel_display_ver(data.devid) >=3D 30,
> +			      "Test not supported on this platform.\n");
> +		enable_fbc_mode(&data);
> +		test_dc5_retention_flops_fbc(&data,
> IGT_INTEL_CHECK_DC5);
> +	}
> +
> +	igt_describe("This test validates that DC5 entry should not occur
> during "
> +		     "continuous page-flips with FBC active");
> +	igt_subtest("dc5-pageflip-negative-fbc") {
> +		data.dc3co_fb_format =3D DRM_FORMAT_XRGB8888;
> +		enable_fbc_mode(&data);
> +		test_dc5_pageflip_negative_fbc(&data,
> IGT_INTEL_CHECK_DC5);
> +	}
> +
> +	igt_describe("This test validates DC5 state entry while FBC is active "
> +		     "before and after a suspend/resume cycle");
> +	igt_subtest("dc5-fbc-suspend-resume") {
> +		enable_fbc_mode(&data);
> +		test_dc5_fbc_suspend_resume(&data,
> IGT_INTEL_CHECK_DC5);
> +	}
None of the new subtests disable PR or FBC at the end. dc5-pageflip-negativ=
e
  and dc5-psr-suspend-resume call psr_disable() at the end, so please do th=
e
  same here.
 =20
sure, will add disable() at the end.

> +
>  	igt_fixture() {
>  		free(data.debugfs_dump);
>  		close(data.debugfs_fd);
> --
> 2.53.0
