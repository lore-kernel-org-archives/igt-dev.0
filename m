Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD40B606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 15:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jaiB2ZDa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69F6D10F735;
	Mon, 21 Dec 2026 15:46:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E029210E126
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 15:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797867934; x=1829403934;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=FsnFJ284ac8TVjf4M1PFi0DuHOC3vCPCnJa3+PJGGJ4=;
 b=jaiB2ZDaC4qq8QmfYAfK+3QrNMgJS05QJub4+jMOBSOXWH5GVUxGyrF4
 jZK6omZwg6J7CeVkESOi46gItMCbj8qGEVtFRoNT6Yk+bxinsb9P5agt7
 y3bpipeaX1pQiE86mrrAo/nCkLsmKGyigRym0InqCsDggrd9MlEYS3F6r
 lyUtckNN9Kss4OAvgsLoohN99OySLz5/X3k7ry1J5kZ29R2WSlBSGAgHP
 b5IFiiB4LL/wkcr+FkkLbD1/epunfbfASZixCdjxtXguta3mjng+2i8PN
 uqEsHICAolfZQfWIRUizaFTr8avVVofy24wi9lcE6SfFPspQy53TVyin9 A==;
X-CSE-ConnectionGUID: EGlygR21ScGU0k8+xwp6/g==
X-CSE-MsgGUID: 0NGXYEZFTh2Oj+8xKW7gSA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6899466"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6899466"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:45:27 -0800
X-CSE-ConnectionGUID: YoJ3Jz+JQcymiH29Zoix6g==
X-CSE-MsgGUID: 3kRf0volRheXxO+Je3GR9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19066345"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:45:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:45:25 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 07:45:25 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.18) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:45:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wkyBzXGuoTUHNIre/D7mR9TM5hwA82eapEjITTSYGmDl6KsEvCB8bQgEfRoyPs6aAs21gmZmocMRZ65HOSzNcM0qEhJg13WfatIaIFjzJa8xPU6xBXvk/E6ByM+m1lfgwf40PlqD0KnL0sd87IhJ6CL816ZGsaxLuW2HsVWGHEm3UpExA+NFRHV/QGBdvyNZsR9vt9g7UHF1JOssD0E6OcZWxQEgVuG4ZwRJG+99v3HNpfznoBW6oG8D0UxyTMYA6Jzf6cr4HKeh4XcNOSLW269ate8h1IB35iLSCczFgsybAfhQoPceI7Gm9n7vfp8zh+d0RHRD1oe5yVA09xfwuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FsnFJ284ac8TVjf4M1PFi0DuHOC3vCPCnJa3+PJGGJ4=;
 b=FFy9ypvZWFD/84hX99VjKiuYqUKMKRZMg6XobpLUBt8LjkpAVQIZBzOV5LlIcrG3aOs6ixkrin/sjN7i86oDM4Zl9LQQJxwpQVh9eSDe9sO918CPExVrdFo1NQPv2Ji9MjgWt7lJMeW1dwjJurcL1itacvMXHk4XPVSD9Vh3QMpTBVVeHDXJZNOS9fAp5nRwRxgPkjPl0Fif/tdi8+1JEIoMQeTLkU9G9JkzI6nZLzOaXQLL7RcyqwQ7C1gE1hZGyRRuqs5VWTD/Zzcfhvaaow1Ds5sfOgXUZmLDegg56Nq2rSMGodGN7wJLatDzGLBgxSB+FKbweHonSD5vjUYeOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB5325.namprd11.prod.outlook.com (2603:10b6:5:390::19)
 by CO1PR11MB4883.namprd11.prod.outlook.com (2603:10b6:303:9b::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Mon, 21 Dec
 2026 15:45:20 +0000
Received: from DM4PR11MB5325.namprd11.prod.outlook.com
 ([fe80::a1ba:c191:333b:b6a0]) by DM4PR11MB5325.namprd11.prod.outlook.com
 ([fe80::a1ba:c191:333b:b6a0%5]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 15:45:20 +0000
From: "B, Jeevan" <jeevan.b@intel.com>
To: "S R, Avandhica" <avandhica.s.r@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
CC: "S, Sowmiya" <sowmiya.s@intel.com>
Subject: RE: [PATCH i-g-t v1] tests/intel/kms_pm_dc: Addition of FBC and DC
 states concurrency subtest
Thread-Topic: [PATCH i-g-t v1] tests/intel/kms_pm_dc: Addition of FBC and DC
 states concurrency subtest
Thread-Index: AQHdkFsqKaXCITo7ck+EN4GasE3OLrdnnOcQ
Date: Mon, 21 Dec 2026 15:45:20 +0000
Message-ID: <DM4PR11MB5325FAA4ECE0B08FE913020790592@DM4PR11MB5325.namprd11.prod.outlook.com>
References: <20261220082051.1135944-1-avandhica.s.r@intel.com>
In-Reply-To: <20261220082051.1135944-1-avandhica.s.r@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB5325:EE_|CO1PR11MB4883:EE_
x-ms-office365-filtering-correlation-id: ffa42765-b2ce-445f-1ccc-08df5f796b30
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|10070799003|1800799024|10067099003|3023799007|6133799003|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|56012099006|38070700021|11063799006|18002099003|22082099003;
x-microsoft-antispam-message-info: lFYOVqFdROVrwp+3FOrfRznpsF8+Lgdg1mg/0ZE15f4/9pTHTwyQwAZIBM9zDMi28Dq0Ue5d5mnMXVyiiS+RDJuc+ojSejc37ddDJcaI5F0KqGf8PjFm1TGjH2q7ckb0XtWM6wsli5MP1Jg2qovXy5RsPoW9E8L+5CImvQTf63gxEHrUt6DJbSgKEkWXU6iiX9+VYZF+l6ltnOeFmddtEzH+mknXJitj0lvTwqF84UZCjSCcOT4kujmhdgB4LhqxYTeLWIXtXfqEmX8hzdzsZU0MAWBTPai89ypoJXa98RpRqjowHmpE8cIcGIZLC0lkMCBn3ojvXQ7cXRTwWPoRRd0BoiVwk7NTCMyP0ZMN1g01K4TCqubWg9C77QUFVs2ZXWfXPgXuwLzTgAhs14sYjS3hBL/uqwZbkotqcxwiNDjvplRobr7thWQ4Ssg+U+2SiDf7fPVKZb+l3gkmOSS5WN06RDI3GMF/Qg5m8OW9XDy5I9nIgIVPWLkBJu/DwQMGzsSEKbWsRlzR8R09uHm5uMK+U9euz43ximFTulRn/dSqdLXvQc1XcjqzS8qnW+EcjcwzY7A3rPBbOOBFVAMk8Mb7jswezsc7/yTw7Zm0CuRJGZtp6FtvgPEljlkC2g6UtdjDvvcBenW4Xo8urdqkeX2qTEXGV+Cq5oHe2h/PVrvZl+zBog4icDSV4/JZvu6a/MxIzm//gj8NrCRkIGboUNdPU8gVYbJhIsvwr7IXSQ8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5325.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(10070799003)(1800799024)(10067099003)(3023799007)(6133799003)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(56012099006)(38070700021)(11063799006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?s7J+pcf3kwqQgoowWHzGY1BOnsyOCK/Ur96ntbtDO9SAWtVOOMetL9jseKVX?=
 =?us-ascii?Q?hYn9hTYLGs/qQK3veNd/euSUW1ukucrfebt1bitIUz/gM00cakAzSnFzD3e5?=
 =?us-ascii?Q?tmHOzAs8FlqW+KpF7G8kPFfAMCYxodqk86F5H0/C0HgiBn/j3skNR2Mnr1su?=
 =?us-ascii?Q?3LqOu0SbWBGg0CpeO0pd9wT2D+RNymPTIMg0d2taX36xtxNmjUSJCL8eXERZ?=
 =?us-ascii?Q?L1wZ4V6di9moIiNblluHZ3wfTMoU+HIfYenrpPNP/0nCXjA2xSogqrVWg9El?=
 =?us-ascii?Q?0vo0yvqr/NSrUiVe4bW1jaj4hxeP+gbx0ttfHeOjtHp4UEijpiZauV0veOx7?=
 =?us-ascii?Q?g6sDkIq72Shsw8sqKkVpnD6L4feCJtUR0X7S9fj3zCQdvgB/G3AakhEFrUji?=
 =?us-ascii?Q?y3y5yY4U0l14VgTxKbFLvh11KbIrZMaA50hjsGc3Pi8FRJGDkS3YceYXVueY?=
 =?us-ascii?Q?OTplIcMh0ir1kjW/Bmx+M5Uh49wFtxNlenBHxnvrkA8X0iu/zpNq8+cp9ExJ?=
 =?us-ascii?Q?H++mKsMRpGj7ERXrVu/4ulh14nzw1nrflfNqytKyJmcoWpM67g2gm/LqxcBw?=
 =?us-ascii?Q?PRQj0uELjQtKFEA1B+yvG68tyS56t/wfsSsqU/DS+17q6mFl8QwzSlii7quF?=
 =?us-ascii?Q?bTRtY6K8ZYOoAXuQcscfyvfgWgdzY+CZxkgoefeJw0SPQks7AAFEbpUnh4nA?=
 =?us-ascii?Q?OUFhvMqAUtWoUaIG/J2hBb0w43JzabAWriAW/UevT4C6pmGn94406xuSFVUV?=
 =?us-ascii?Q?MTJ95iFU5jnjtCQG1EnsGuI/WcRJPK9O3dLNebci/6zdkRKYFeC5+mCj0b+m?=
 =?us-ascii?Q?t+12hgFD5MQYOam23uImlByMfWiKPb8DBuFtk8IaKW1fmINaJrEsHctN/p0b?=
 =?us-ascii?Q?ahIIykbG7hITv7uZzVROc2U3vFF/aPtlNc0xN43dqEZamhKyJn44XHpA2wZ+?=
 =?us-ascii?Q?8Vlk2qCn5YtGcqDekC9qYmkP/N+htL2dbccI/z0v4/NtdfxVYBzTU8SnjpXP?=
 =?us-ascii?Q?fpVq2PiW5xrJGORbZeNTts8BVYfNjr9SVrRQbdzNaKaKwFgvXMz/AR7CFb28?=
 =?us-ascii?Q?Vl/2XumUS65OpSnvJezCH/d35fz2i/Up7AA7bmZpeTMWrSSHCuSZrK6UumpO?=
 =?us-ascii?Q?0QgC9hH9gwJIOZhkF0vM2a819vElSu4lrLJT+0WauDEsChgUE00VMlHwmMDB?=
 =?us-ascii?Q?Oj0+kjWzoedNQSMqSKHYCeNVlfE8zy4Vlk0yL5es+jdkzPPJXIf1cRhJ5+JW?=
 =?us-ascii?Q?ue1fyPus7PKXrCZFAjos5cZmpttUUurQaMDedpCPu/5+UF89q+LGE0zcU+YN?=
 =?us-ascii?Q?ZJEJM6nVLPxGDxrJzKQlwfwYOjChVM6lOSMAOQEW3qp7ufzbpbc/AhC2d6TM?=
 =?us-ascii?Q?nqrYUHQYcUgzpshw0eHwbMbsXqwALU0Ey90u4cKiBoeUxkzhnJ36/mmhqs73?=
 =?us-ascii?Q?xjpAAfUajWRutE71BrtcVr/1f2gHlShfgtxH5Q1psn2P687wtc24L6j+eWBh?=
 =?us-ascii?Q?XgzV+3JnxNydnjrI15mBqK3H9SEhuiRpzJA0gc9nBJa+lL8q87CKg8UQgvpM?=
 =?us-ascii?Q?1O8ayDxhh4Nw+JFat5mfP27cH+fDI11HL80EZH7PauwrqYMkav/JDvXYZ1LK?=
 =?us-ascii?Q?kBFwE8vggo1PPFIW4oarCWZg6J+7EWZD0LPeu1IOBGdESyuP/Wv+ngfACVVK?=
 =?us-ascii?Q?3AkKrQV+dHxtle/X9L0OaHWpnzRxLW58pZNos39nQENeJYi60Jq46qwHv3Sq?=
 =?us-ascii?Q?qLQPIjTvQfGk/nbqboNhDJKPeUqqNER7raqNjiOPNjsJbfPhiaN/?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: j+ZIy07PMNPGcYZUG3tpYVaWxpndw5iQ8qYBTOnUtDy32Cm86QwneONwS0lmooQjyY4Jzi1e6I/IA+4z15ZcdONiuKhyuH+2BFtDGzGhgS+pTC1RZcuG2rJbwea+pXuWCHR+cDYl+g8/g0LT+F8URpZ1UJ6qUeDpSUdk2MUOKlKc9dJK1ZpWpXP2YxwnIE6dsxSsaZl5o7hfCQX0Yi4CADqxkn1fbO/4+o8bhSEfn3WUYNr2CKO455+yChe/drJXqCpwu2Rtws2PulryA0Hk0ud8VwIPSFXw91HgunifrL0xysf/XR7zZjx+MreyuHfFslPqx5C72mgW/UmBp4ICZA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5325.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ffa42765-b2ce-445f-1ccc-08df5f796b30
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 15:45:20.3658 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wdg+usQ8vC00DDjywkzaqtR1AYk14UXn80Q2I+oCiRMutnokMe24cH1w/Yu/u/1tXFmkDAqh3dwpE36jVSqrjg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB4883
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

> -----Original Message-----
> From: S R, Avandhica <avandhica.s.r@intel.com>
> Sent: Sunday, December 20, 2026 1:51 PM
> To: igt-dev@lists.freedesktop.org
> Cc: S, Sowmiya <sowmiya.s@intel.com>; S R, Avandhica
> <avandhica.s.r@intel.com>; B, Jeevan <jeevan.b@intel.com>
> Subject: [PATCH i-g-t v1] tests/intel/kms_pm_dc: Addition of FBC and DC
> states concurrency subtest
>=20
> Adding concurrent subtest of FBC and DC states. The new tests validate
> correct FBC behavior during DC state entry/exit, verify FBC functionality=
 while
> the display engine is in low-power states, and exercise concurrent frameb=
uffer
> activity with DC transitions. Negative tests are also added to ensure FBC=
 does
> not incorrectly allow DC state entry under unsupported conditions.
>=20
All the new tests run with Panel Replay enabled (enable_fbc_mode() enables
PR_MODE), so these are FBC + PR tests. Please say that in the commit messag=
e
and the subtest descriptions. Also, there is only one negative test, and it
is the existing pageflip negative test with FBC on, so "Negative tests ...
under unsupported conditions" overstates it.

> Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
> ---
>  tests/intel/kms_pm_dc.c | 306
> +++++++++++++++++++++++++++++++++++++---
>  1 file changed, 284 insertions(+), 22 deletions(-)
>=20
> diff --git a/tests/intel/kms_pm_dc.c b/tests/intel/kms_pm_dc.c index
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
>   * Description: This test validates DC5 state entry while PSR is active =
before
> and after a suspend/resume cycle
> + *
> + * SUBTEST: dc3co-vpb-simulation-fbc
> + * Description: Make sure that system enters DC3CO when FBC is active an=
d
> + *              system is in SLEEP state
> + *
> + * SUBTEST: dc3co-framedrop-check-fbc
> + * Description: Verify that DC3CO entry does not cause frame drops and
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
> + * Description: Validate DC3CO counter increments before and after a del=
ay
> greater
> + *              than 6 frame gaps during video-like load with FBC active=
.
> + *
> + * SUBTEST: dc5-fbc
> + * Description: This test validates display engine entry to DC5 state
> + while FBC is active
> + *
> + * SUBTEST: dc6-fbc
> + * Description: This test validates display engine entry to DC6 state
> + while FBC is active
> + *
> + * SUBTEST: dc5-retention-flops-fbc
> + * Description: This test validates display engine entry to DC5 state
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
> @@ -152,6 +187,25 @@ static const struct dc3co_test_case dc3co_cases[] =
=3D {
>=20
>  static void assert_dc_counter(data_t *data, int dc_flag, uint32_t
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
intel_fbc_supported_for_psr_mode() always returns true for PR_MODE, so this
require never skips.

> +	data->op_psr_mode =3D PR_MODE;
> +	psr_enable(data->drm_fd, data->debugfs_fd, PR_MODE, NULL);
> +	intel_fbc_enable(&data->display);
> +}
> +
setup_fbc() calls intel_fbc_enable() again, and setup_dc3co_fbc() calls
  psr_enable() again. Please enable each of them in one place only.

> +static void disable_psr_fbc(data_t *data) {
> +	psr_disable(data->drm_fd, data->debugfs_fd, NULL);
> +	intel_fbc_disable(&data->display);
> +}
> +
>  static void set_output_on_pipe_b(data_t *data)  {
>  	igt_display_t *display =3D &data->display; @@ -177,7 +231,7 @@ static
> void set_output_on_pipe_b(data_t *data)
>  	}
>  }
>=20
> -static void setup_output(data_t *data)
> +static void setup_output(data_t *data, int choice)

An int "choice" passed as 0/1 doesn't say what it selects. It also isn't
needed, see below.

>  {
>  	int disp_ver =3D intel_display_ver(data->devid);
>  	igt_display_t *display =3D &data->display; @@ -202,9 +256,14 @@
> static void setup_output(data_t *data)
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

The FBC tests also enable Panel Replay, but this path drops the PR sink
check, so it can pick an eDP that doesn't support PR. Please keep the
psr_sink_support() check for all tests and add the FBC check on top (e.g.
a bool data->fbc set by the FBC subtests). Then the extra parameter goes
away.

>  		igt_output_set_crtc(output, crtc);
>  		data->output =3D output;
> @@ -219,7 +278,7 @@ static void display_fini(data_t *data)
>  	igt_display_fini(&data->display);
>  }
>=20
> -static void cleanup_dc_psr(data_t *data)
> +static void cleanup_dc_fbs(data_t *data)
>  {
This rename isn't related to the patch, and "fbs" reads like a typo for
"fbc". Please drop it.
>  	igt_plane_t *primary;
>=20
> @@ -385,10 +444,25 @@ static void setup_dc3co(data_t *data)
>  		      data->op_psr_mode =3D=3D PSR_MODE_2 ? "PSR2" : "Panel
> Replay");  }
>=20

> +static void setup_fbc(data_t *data)
> +{
> +	intel_fbc_enable(&data->display);
> +
> 	igt_require_f(intel_fbc_wait_until_enabled(igt_output_get_driving_crt
> c(data->output)),
> +		      "fbc is not enabled\n");
The test has already checked that FBC is supported. If FBC still doesn't
enable here, that's a failure, not a skip. igt_assert_f?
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

> +	igt_require(intel_fbc_supported(igt_output_get_driving_crtc(data-
> >output)));

setup_output() has already filtered on intel_fbc_supported(). If it found
no output, data->output is NULL (or left over from the previous subtest),
and igt_output_get_driving_crtc() then dereferences NULL. Please clear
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
> @@ -504,7 +592,7 @@ static void detect_dc3co_framedrop(data_t *data)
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
The DC3CO tests are already table driven, so please add an fbc flag to
struct dc3co_test_case, e.g.

        { PR_MODE, DRM_FORMAT_XRGB8888, "pr-xrgb8888-fbc", true },

and branch in setup_dc3co(). That removes all four copied functions and
four subtests.


>=20
> +static void test_dc3co_framedrop_fbc(data_t *data) {
> +	igt_require_dc_counter(data->debugfs_fd,
> IGT_INTEL_CHECK_DC3CO);
> +	setup_output(data, 0);

The other three dc3co FBC tests check display ver >=3D 35 here, but this on=
e
checks it in the subtest body instead. Please make them consistent.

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
> @@ -580,7 +694,23 @@ static void test_dc5_retention_flops(data_t *data,
> int dc_flag)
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

set_output_on_pipe_b() doesn't reset data->output. If there's no eDP on
pipe B, data->output still holds the previous subtest's output, this check
passes, and the test runs on the wrong pipe. Please set data->output =3D NU=
LL
first, and use igt_require: no eDP on pipe B is a skip, not a failure.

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
The counter is read after FBC and PR are already active, and setup_fbc()
has already waited for PR entry. The display may already be in DC5, so
assert_dc_counter() waits for another increment that may never come, and
the test can fail spuriously. test_dc5_retention_flops() reads the counter
before setup. Please do the same, and call igt_require_dc_counter() at the
start of the function.
> +	cleanup_dc_fbs(data);
>  }
>=20
>  static void test_dc_state_psr(data_t *data, int dc_flag) @@ -589,13 +719=
,28
> @@ static void test_dc_state_psr(data_t *data, int dc_flag)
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
>  static void cleanup_dc_dpms(data_t *data) @@ -776,7 +921,7 @@ static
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
>  	unsigned int pre_val =3D 0, cur_val =3D 0; @@ -869,7 +1031,7 @@ static
> void test_deep_pkgc_state(data_t *data)
>  	igt_assert_f(pkgc_flag, "PKGC10 is not achieved.\n");  }
>=20
> -static void test_dc5_pageflip_negative(data_t *data, int dc_flag)
> +static void dc5_pageflip_loop(data_t *data, int dc_flag)
>  {
>  	igt_plane_t *primary;
>  	uint32_t dc5_prev_counter;
> @@ -877,16 +1039,8 @@ static void test_dc5_pageflip_negative(data_t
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
> @@ -908,7 +1062,27 @@ static void test_dc5_pageflip_negative(data_t
> *data, int dc_flag)
>  		     "DC5 state incorrectly entered during continuous page-
> flips\n%s:\n%s\n",
>  		     PWR_DOMAIN_INFO, data->debugfs_dump =3D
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
> +
>  	igt_fixture() {
>  		free(data.debugfs_dump);
>  		close(data.debugfs_fd);
> --
> 2.53.0

