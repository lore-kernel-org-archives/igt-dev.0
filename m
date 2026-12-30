Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C80606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 04:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kkaBFNq8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F1D1F10E116;
	Wed, 30 Dec 2026 04:35:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C42010E116
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 04:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798605274; x=1830141274;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TgNe+0hex72PxtgpKmbd9LzMW6fIl1FEVB5MKOnPQM4=;
 b=kkaBFNq8XnT/7b5q7RYWhtlRd7e8fsKGqC0+/66tHB5kgQ7Gzu9+TbAH
 cqp10rMWHTaZEnJ9q8IcvDf1sT85ua4W49xxVxqcabG+wRBvseCeqRciC
 r6CEvC2c3vnChPvYgkaxrSKRbCRwExJFvZaoI2+4SIK1J9lKsV2eQgw1J
 uHLnUW1IiQCygx7tbDmSnUvrFt9oJUvGHKQkgIqOyBMFbSnqLOFzDU3c5
 jRsS61DWIfVY7nj3NbteYvzJSGVkoaTJ8qK0OcMOquhGnOPU1MbIVtrth
 DDeM/l1cxjbH7Mb0Z+naXuJqZTLu6BpMHmmodMZvBVEJUdlUs2cSQOSKT Q==;
X-CSE-ConnectionGUID: gzeHWk4AQe+a/MgHDZiohw==
X-CSE-MsgGUID: SP4zsnXxTMqnaCHUoTcbtg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="1178997"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="1178997"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 20:34:34 -0800
X-CSE-ConnectionGUID: 08T7FZ4PQHSY059A7tQlXg==
X-CSE-MsgGUID: xQJJt/dHS9aNeB4AQHBdKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="18414304"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 20:34:30 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 20:34:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 20:34:28 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.49) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 20:34:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MVGB4D4hlk3N79Shhfs6UnYddgxG+IMFOyUIUhYX0fyOz6ct+x8iAvgiI63r+HSFED08Uf8uQFB7BV7DaNq2MiBDTjBaexi8ggPG0AYUGTHpMh9jSZsFRYDrMEwqAaI6rQoW+h0dhaup1/MR7gx0Ud65HdxYp2bbYarwU94HdmJGcnm3WiNSBmzpnkdyZTERHfY8BEnGPakUmzH9uQE9Wb62KqbIe2Jt1TpwFaZVfqZ2jMGn4ikUQC5C4Qwi3WQFXAFFJnTqWx1vPqpBgXEZRpPi0abbWiIYsjbxwvke25l6GiKB+F0qRKu7ZLz/WtsxnkGADQ7MKt0ArfgfgUVSGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LPRh/smWnvac1e48n2kTZgFUKjru1607C7mDNEu6OVQ=;
 b=k2dSMG1qvjcnDVx3+hdeZPbcu7fZXkIfnkUHV0r10elQVi650nIeoFJWBCmSwj+THhl22JAF7qsEnL+9TXDVvtHCTtRUYqM0/zUfCQHmjnwl9soqDwS3TVpZkrZnoy+eHGXT9HI2zwM6wgiP0C5aDWR1XiRP9S7TVI40r9vaffT/nWXItW+UMjlMtktijZDGgUcZ+oHSoxLlxlKE6vTTx5TsvlGxloMUDNmZEhc3GkJ9Z4tiQOZ4Hyh3VQNBnMQfSk+WhsTXTYr6KNzWU8j4hBVgTdrJI8anK+SBmR0dZyKKxSr3GsNNpUHrLgGqbRwdxDw88m+HTxTMgDnR27pA9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA1PR11MB8175.namprd11.prod.outlook.com (2603:10b6:208:44f::12)
 by DM4PR11MB5280.namprd11.prod.outlook.com (2603:10b6:5:38b::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Wed, 30 Dec
 2026 04:34:26 +0000
Received: from IA1PR11MB8175.namprd11.prod.outlook.com
 ([fe80::54ac:6bdb:ce41:3768]) by IA1PR11MB8175.namprd11.prod.outlook.com
 ([fe80::54ac:6bdb:ce41:3768%4]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 04:34:26 +0000
From: "S R, Avandhica" <avandhica.s.r@intel.com>
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>
CC: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: RE: [PATCH i-g-t v3 1/3] tests/kms_plane_multiple: Fix plane count
 and shuffle bugs
Thread-Topic: [PATCH i-g-t v3 1/3] tests/kms_plane_multiple: Fix plane count
 and shuffle bugs
Thread-Index: AQHdfi2aulFpPWc59UmTzrRmPJ5hJbdJ3RWAgAKvCgA=
Date: Wed, 30 Dec 2026 04:34:26 +0000
Message-ID: <IA1PR11MB817594DF74E1FE5F8FDA1199B120A@IA1PR11MB8175.namprd11.prod.outlook.com>
References: <20261127051010.937287-1-avandhica.s.r@intel.com>
 <20261127051010.937287-2-avandhica.s.r@intel.com>
 <h2ga64c6p5udcjvgn6xl3xssqic4ybv25w5trppz2fzay2e2qr@mjw2xy72wruy>
In-Reply-To: <h2ga64c6p5udcjvgn6xl3xssqic4ybv25w5trppz2fzay2e2qr@mjw2xy72wruy>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR11MB8175:EE_|DM4PR11MB5280:EE_
x-ms-office365-filtering-correlation-id: 0869174b-a1ca-430a-55b5-08df662e2fa3
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|22082099003|18002099003|261022105027099003|10067099003|261102123227099003|261021121427099003|38070700021|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261021123027099003|261022113327099003|261009223027099003|56012099006|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info: by7U0PaoGm0RIu5i1F0M8V8dn1Jm4k0kS/vssTcNS8SgpU4piZPj73Y0wkXGrImCe49LD01DKyYgy0ngtsSaW6hPKcKQT5bDX9Ps56CHo4w1pJjcqv/XfAj33cPXFjzQUUu8N2rEJZ00qtDv3bDcGUXRDJ8OYJQ0ONpvt7GEj8cSi+e56OZqd4ebntG/V4IO+aRCXJPAlepudY2kSg+4/TG0yGct0nDVwlQDw4u6VVoEqL1bx9/EZ0d+TmLWdT4jr+G4AqRSuNIp+G4FvK1jZhah/on4K9S9n0vanG/n0NutChzxUoPH5orqBSzymta0Lgay7T7ByeNjKBozGtUXftp8McKZ27aN34mOa5k34uU1EZ7mHiEqy/xAnYMODmd2k4y3X50/CHSbWMyQHEGUElotpg6gyHMW1psWoYdg1DkxnRAn3z883AksnIeOJY6F3NSSd4G2w9T7KI1lnCI3+Ih6EUFZ0/Gv1E9h6ma3UmbsKop+tnhAn/dgjxlEl4xKT/DT/q08nUvRvs18govyLVYVSU1XGiqBj2R8Hrkfgh/4HAEsOPGR3zB+vKvdhSkwfvYG4AGBTezNuUzFLO7Lmi4ok3XiJIT2q1TLYpEmlsWBfRdToOjTd9xU43GAwBKrbWXX6W7/0YTlDz4nSNLVcRqWHlGcUPJc3oZ+nuU0Cjn7I+fp8ZhlMKqQ2qWGgq8jb7FzcS5C7ifHebfhPHzfJT2I3FfK/lg5djyIOl2wxbE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB8175.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(22082099003)(18002099003)(261022105027099003)(10067099003)(261102123227099003)(261021121427099003)(38070700021)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261021123027099003)(261022113327099003)(261009223027099003)(56012099006)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Zk/hMni4pGVJBNni/ilr4iO+J6NgDX22jEOVvfjU96rmjIlzTrex5pgDU9BC?=
 =?us-ascii?Q?mron/n0uD1Ufvhc1n92TQ05qfv4e9akhXQC2IS5Bx3q5hBIVsE+5zt1t3/pH?=
 =?us-ascii?Q?3m/9dZwr0iV1DHNcAZ3amTTf4Z0fFOGhF7LJK4G6MBAWz0kOVCpwauUITu7n?=
 =?us-ascii?Q?lmIasG1BVuPeBgOOpSw7kIslkLuqggMeCc/nwEvVeXX3xp3NnvIsiNqmVMtV?=
 =?us-ascii?Q?6qQmpxQW6mVM7Nb6+uvPbuTGccMgOGBOIBytK6HfOlvjDUYCgFVKWkXFPOgg?=
 =?us-ascii?Q?7JUe6+Gof/uzam71RHlTp6oEe3ae8T6EEbEQeHAQ4ERF3BSWMNe3t90k7P/0?=
 =?us-ascii?Q?7lZNs/R0lYbqUANcY1rGly3KlaJ4lAQVlk7BYgImNrtXpkdGV7JU+ESQ4yhF?=
 =?us-ascii?Q?BNgAfj3Qfvq0WdMbJnzmBaE9Ewx3Y7TifoOAOmktcIVt3psd9a9Zq6jB1lep?=
 =?us-ascii?Q?XQFPf54HQFDDeURClTtgyzB4Gneq91BQ2oCO+K6dxgybxdNgiblyVfF9TqYY?=
 =?us-ascii?Q?Yc/TkNWsZbfLgvTnQRADB7zqGcHUsuCRSALGldMkLc/xKQWRte9c3XK48VVe?=
 =?us-ascii?Q?LbnWBG+jujLBWpzwvh7WzltmNUx5m8usBdwqb/ieH59RXS/tS7DaYzPRyqos?=
 =?us-ascii?Q?I2cwWgHHhDvQmZTdAGUjNa6rb8J9J4Ca6juREMaCpVUzChljZmo8uVEkrQu5?=
 =?us-ascii?Q?/Mf0gZQBuWMBGxMe7xbxbXQLNYs4oHodHSi/Uy1Ejl0zOYN+Kw/nml0NAJ/l?=
 =?us-ascii?Q?FdW4KmJVvwlFIMk9q62a4h3b+yxFtzgAcGo2dKFst0D09jte3OTKWZVXFSMT?=
 =?us-ascii?Q?tw6z5jxr2rIJPORO/uZazodOUaYrrR3qgROXueVij8lidogQrJf99dy2Lm/E?=
 =?us-ascii?Q?jlx5IYrHl0RiBXu7kbU3oVUaFNKj/eK+ULybaj2QWTA+OdMhoK2yOKdb4aR2?=
 =?us-ascii?Q?curVlsYa50/y0pXH9z8LvXJbwL0YdN0tywppMJLYybYOpDJMfPWrhhZNTbnV?=
 =?us-ascii?Q?5dMjNwqrNVLD5pgnH8jCpfl0jAEvnD6GfhnBYoocHAb7IyHa4R6rKAz4c3Yg?=
 =?us-ascii?Q?vgGmZEjGya6k7TIjj9v2IjIB057LU7Cj69fk5UqJMcrVVrAOcDWPYSvpM08+?=
 =?us-ascii?Q?kQgWBO2h6QwD4Sc66lf2xvrNg7xw5arzhBwaWdREuMwZbgUUxL/DzlXwHms0?=
 =?us-ascii?Q?UPkHwZF6xsveqZAS5qF1Nc9M3GVErjCwCkc3E4WUNCL/KYfKaprNHAS+gEMA?=
 =?us-ascii?Q?cUlKZWs4bdOz/IZXrwUwVE1LwgctBfr2oEhelJMdSD1yThOaEMDrnNaYsjXw?=
 =?us-ascii?Q?iIENTaAtWbmT/GyzyYqdVRLh71wTymwSIn7YcN7LGPc7jGAjKkujOeX5Pm5P?=
 =?us-ascii?Q?cPdN8ZOGoWXHv8727UgG4hQgRLv4xuNIJPhm9jMGmjHUED5EljLeUSAR7Guc?=
 =?us-ascii?Q?f0M8HYjvEJGJZu52zI/+m7arpHIMQ0gdpyzB6OQ/oJhCgM5H05OQCCwaOATD?=
 =?us-ascii?Q?xWUN1FPeKhbSmazVJNyx5wstYSa6cr8tYN8th/tJQPXOjorUsJFWEoK03emc?=
 =?us-ascii?Q?HL6VtfhhnJnCWiuZ6iIFf7aYiE6tghQwN1KmsGfCjbyEPN54toN2EH6AKw+P?=
 =?us-ascii?Q?P/9qjhjdwGHPW7skKUc+kb3b5jl9ln2FafNtoRp5SH6qpbyOOI9D7cEOoHuW?=
 =?us-ascii?Q?Zy2IGpGfa8KCp+8jENc53M4DcpHrxMsoTCHEbn8SM1EOhjkRtFFOZ4eJs67f?=
 =?us-ascii?Q?9LA3vZxW7g=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: KHKZhpBWDzQamfwF1kI+fpJzAHyauVsEx4tO1ulEKy3y8zmaaGeRMxgzJK0Ef+N3kRU3kcpPWXlEUor8Z6bJGb8C3WL0WhzayioMJjkDA4AfHWwy+FN3HLaUwIZbgp7LVx+ucvtx1yeNbN1iqQOuxu1SBCjkBjkjDFJPUFSAJJ2sdNqucPEisZfM8SgSTpmkywIKUXPZe1qhSpkKZALNE/hMAqTluDylcVPYmoyFsYXCEAIzP+HBRH9cxRyhHQ6a55Aq/Ad2DkZq2GXi+aEEH7W8ZMs7p2Cwt4bKcvv1qUCoSLqFV4qZuGIuLRkl8FzHlJQvakbGyVvBgtVqb9yHrA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB8175.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0869174b-a1ca-430a-55b5-08df662e2fa3
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 04:34:26.2821 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: RScViMhvNTdbZXu0Uc3avMzYS1IcziNRpXar0hZR0XS++5iM0LmQL1w31D2Bjlcos0pDSkiv8hKzKiZZSvw8Tg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5280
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Avandhica,
On 2026-11-27 at 10:40:08 +0530, Avandhica S R wrote:
> Use the CRTC's actual plane count for memory allocations, fixed the=20
> shuffle randomization range and used try_commit instead of commit for=20
> unsupported plane combinations so that the test skips rather than=20
> asserting.

Please split it even more, one topic fixed per patch, my first impression w=
as that this patch 'shuffled bugs'...

This is not review, few nits spotted, see below.

sure, will do it.
>=20
> v2:
> - separate fix and feature patch (kamil)
>=20
> v3:
> - keep fix for plane count and shuffle range as one separate patch=20
> (kamil)
> - use prefix for test in subject (kamil)
>=20
> Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
> ---
>  tests/kms_plane_multiple.c | 55=20
> +++++++++++++++++++-------------------
>  1 file changed, 28 insertions(+), 27 deletions(-)
>=20
> diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c=20
> index 0d338eeb5..1d53eba92 100644
> --- a/tests/kms_plane_multiple.c
> +++ b/tests/kms_plane_multiple.c
> @@ -105,19 +105,19 @@ struct {
>  /*
>   * Common code across all tests, acting on data_t
>   */
> -static void test_init(data_t *data, igt_crtc_t *crtc, int n_planes)
> +static void test_init(data_t *data, igt_crtc_t *crtc)
>  {
>  	data->pipe_crc1 =3D igt_crtc_crc_new(crtc,
>  					   IGT_PIPE_CRC_SOURCE_AUTO);
> =20
> -	data->plane1 =3D calloc(n_planes, sizeof(*data->plane1));
> +	data->plane1 =3D calloc(crtc->n_planes, sizeof(*data->plane1));
>  	igt_assert_f(data->plane1 !=3D NULL, "Failed to allocate memory for=20
> planes\n");
> =20
> -	data->fb1 =3D calloc(n_planes, sizeof(struct igt_fb));
> +	data->fb1 =3D calloc(crtc->n_planes, sizeof(struct igt_fb));
>  	igt_assert_f(data->fb1 !=3D NULL, "Failed to allocate memory for=20
> FBs\n");  }
> =20
> -static void test_fini(data_t *data, igt_output_t *output, int=20
> n_planes)
> +static void test_fini(data_t *data, igt_output_t *output)
>  {
>  	/* reset the constraint on the pipe */
>  	igt_output_set_crtc(output, NULL);
> @@ -212,7 +212,7 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_=
t *color,
>  	int *y;
>  	int *size;
>  	int i;
> -	int* suffle;
> +	int *suffle;

Style fixes should go in separate patch.

Sure will move the style fixes into a separate patch.
> =20
>  	igt_output_set_crtc(output,
>  			    crtc);
> @@ -242,13 +242,13 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, colo=
r_t *color,
>  		int n, m;
>  		int a, b;
> =20
> -		n =3D rand() % (crtc->n_planes-1);
> -		m =3D rand() % (crtc->n_planes-1);
> +		n =3D rand() % (crtc->n_planes);
> +		m =3D rand() % (crtc->n_planes);
> =20
>  		/*
>  		 * keep primary plane at its place for test's sake.
>  		 */
> -		if(n =3D=3D primary->index || m =3D=3D primary->index)
> +		if (n =3D=3D primary->index || m =3D=3D primary->index)
>  			continue;
> =20
>  		a =3D suffle[n];
> @@ -306,10 +306,10 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, colo=
r_t *color,
>  	create_fb_for_mode_position(data, output, mode, color, x, y,
>  				    size, size, modifier, max_planes, &fb[primary->index]);
>  	igt_plane_set_fb(plane[primary->index], &fb[primary->index]);
> -	free((void*)x);
> -	free((void*)y);
> -	free((void*)size);
> -	free((void*)suffle);
> +	free((void *)x);
> +	free((void *)y);
> +	free((void *)size);
> +	free((void *)suffle);
>  }
> =20
>  /*
> @@ -331,7 +331,7 @@ test_plane_position_with_output(data_t *data, igt_crt=
c_t *crtc,
>  	color_t blue  =3D { 0.0f, 0.0f, 1.0f };
>  	igt_crc_t crc;
>  	igt_plane_t *plane;
> -	int i;
> +	int i, ret;
>  	int err, c =3D 0;
>  	int iterations =3D max(1, opt.iterations);
>  	bool loop_forever;
> @@ -349,7 +349,7 @@ test_plane_position_with_output(data_t *data, igt_crt=
c_t *crtc,
>  			iterations, iterations > 1 ? "iterations" : "iteration");
>  	}
> =20
> -	test_init(data, crtc, n_planes);
> +	test_init(data, crtc);
> =20
>  	get_reference_crc(data, output,
>  			  crtc,
> @@ -370,7 +370,7 @@ test_plane_position_with_output(data_t *data, igt_crt=
c_t *crtc,
>  		igt_output_set_crtc(output, NULL);
>  		igt_display_commit2(&data->display, COMMIT_ATOMIC);
> =20
> -		for (int x =3D 0; x < c; x++)
> +		for (int x =3D 0; x < crtc->n_planes; x++)

Here I am not sure if this is proper, test specifically count 'c'
so this change is imho strange, but I am not KMS dev so can be wrong here.

I used crtc->n_planes because the framebuffer array is indexed using the ac=
tual plane index (fb[i]) in prepare_planes().=20
Since some planes can be skipped, the created framebuffers are not necessar=
ily limited to the first c entries.

>  			igt_remove_fb(data->drm_fd, &data->fb1[x]);
>  	} while (!err && c < n_planes);
> =20
> @@ -388,7 +388,8 @@ test_plane_position_with_output(data_t *data, igt_crt=
c_t *crtc,
>  		prepare_planes(data, crtc, &blue,
>  			       data->plane1, modifier, c, output, data->fb1);
> =20
> -		igt_display_commit2(&data->display, COMMIT_ATOMIC);
> +		ret =3D igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
> +		igt_skip_on(ret !=3D 0);
>  		igt_pipe_crc_start(data->pipe_crc1);
> =20
>  		igt_pipe_crc_get_current(data->display.drm_fd, data->pipe_crc1,=20
> &crc); @@ -402,13 +403,12 @@ test_plane_position_with_output(data_t *data=
, igt_crtc_t *crtc,
>  		igt_output_set_crtc(output, NULL);
>  		igt_display_commit2(&data->display, COMMIT_ATOMIC);
> =20
> -		for (int x =3D 0; x < c; x++)
> +		for (int x =3D 0; x < crtc->n_planes; x++)

Same here.
this is cleanup handling and it make sures we remove framebuffers that was =
actually created.

>  			igt_remove_fb(data->drm_fd, &data->fb1[x]);
> =20
>  		i++;
>  	}
> -
> -	test_fini(data, output, n_planes);
> +	test_fini(data, output);
>  }
> =20
>  static void
> @@ -430,23 +430,23 @@ test_plane_position(data_t *data, igt_crtc_t=20
> *crtc, igt_output_t *output,  }
> =20
>  static void test_init_2_display(data_t *data, igt_crtc_t *crtc1,
> -				igt_crtc_t *crtc2, int n_planes)
> +				igt_crtc_t *crtc2)
>  {

This change, dropping n_planes in favour of using crtc's should go in separ=
ate patch.

ok will move to a separate patch.

>  	data->pipe_crc1 =3D igt_crtc_crc_new(crtc1,
>  					   IGT_PIPE_CRC_SOURCE_AUTO);
>  	data->pipe_crc2 =3D igt_crtc_crc_new(crtc2,
>  					   IGT_PIPE_CRC_SOURCE_AUTO);
> =20
> -	data->plane1 =3D calloc(n_planes, sizeof(*data->plane1));
> +	data->plane1 =3D calloc(crtc1->n_planes, sizeof(*data->plane1));
>  	igt_assert_f(data->plane1 !=3D NULL, "Failed to allocate memory for=20
> planes\n");
> =20
> -	data->plane2 =3D calloc(n_planes, sizeof(*data->plane2));
> +	data->plane2 =3D calloc(crtc2->n_planes, sizeof(*data->plane2));
>  	igt_assert_f(data->plane2 !=3D NULL, "Failed to allocate memory for=20
> planes\n");
> =20
> -	data->fb1 =3D calloc(n_planes, sizeof(struct igt_fb));
> +	data->fb1 =3D calloc(crtc1->n_planes, sizeof(struct igt_fb));
>  	igt_assert_f(data->fb1 !=3D NULL, "Failed to allocate memory for=20
> FBs\n");
> =20
> -	data->fb2 =3D calloc(n_planes, sizeof(struct igt_fb));
> +	data->fb2 =3D calloc(crtc2->n_planes, sizeof(struct igt_fb));
>  	igt_assert_f(data->fb2 !=3D NULL, "Failed to allocate memory for=20
> FBs\n");  }
> =20
> @@ -480,7 +480,7 @@ static void test_plane_position_2_display(data_t=20
> *data, igt_crtc_t *crtc1,  {
>  	color_t blue  =3D { 0.0f, 0.0f, 1.0f };
>  	igt_crc_t crc1, crc2;
> -	int n_planes;
> +	int n_planes, ret;
> =20
>  	n_planes =3D min(crtc1->n_planes, crtc2->n_planes);
>  	if (!opt.all_planes)
> @@ -494,7 +494,7 @@ static void test_plane_position_2_display(data_t *dat=
a, igt_crtc_t *crtc1,
>  	 */
> =20
>  	test_init_2_display(data, crtc1,
> -			    crtc2, n_planes);
> +			    crtc2);
>  	get_reference_crc(data, output1,
>  			  crtc1,
>  			  data->pipe_crc1, &blue,
> @@ -511,7 +511,8 @@ static void test_plane_position_2_display(data_t *dat=
a, igt_crtc_t *crtc1,
>  		       data->plane2,
>  		       modifier, 2, output2, data->fb2);
> =20
> -	igt_display_commit2(&data->display, COMMIT_ATOMIC);
> +	ret =3D igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
> +	igt_skip_on(ret !=3D 0);

This one looks like a change in behaviour, not a fix?



Regards,
Kamil

>  	igt_pipe_crc_start(data->pipe_crc1);
>  	igt_pipe_crc_start(data->pipe_crc2);
> =20
> --
> 2.53.0
>

-----Original Message-----
From: Kamil Konieczny <kamil.konieczny@linux.intel.com>=20
Sent: 02 December 2026 20:22
To: S R, Avandhica <avandhica.s.r@intel.com>
Cc: igt-dev@lists.freedesktop.org; S, Sowmiya <sowmiya.s@intel.com>
Subject: Re: [PATCH i-g-t v3 1/3] tests/kms_plane_multiple: Fix plane count=
 and shuffle bugs

Hi Avandhica,
On 2026-11-27 at 10:40:08 +0530, Avandhica S R wrote:
> Use the CRTC's actual plane count for memory allocations, fixed the=20
> shuffle randomization range and used try_commit instead of commit for=20
> unsupported plane combinations so that the test skips rather than=20
> asserting.

Please split it even more, one topic fixed per patch, my first impression w=
as that this patch 'shuffled bugs'...

This is not review, few nits spotted, see below.

>=20
> v2:
> - separate fix and feature patch (kamil)
>=20
> v3:
> - keep fix for plane count and shuffle range as one separate patch=20
> (kamil)
> - use prefix for test in subject (kamil)
>=20
> Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
> ---
>  tests/kms_plane_multiple.c | 55=20
> +++++++++++++++++++-------------------
>  1 file changed, 28 insertions(+), 27 deletions(-)
>=20
> diff --git a/tests/kms_plane_multiple.c b/tests/kms_plane_multiple.c=20
> index 0d338eeb5..1d53eba92 100644
> --- a/tests/kms_plane_multiple.c
> +++ b/tests/kms_plane_multiple.c
> @@ -105,19 +105,19 @@ struct {
>  /*
>   * Common code across all tests, acting on data_t
>   */
> -static void test_init(data_t *data, igt_crtc_t *crtc, int n_planes)
> +static void test_init(data_t *data, igt_crtc_t *crtc)
>  {
>  	data->pipe_crc1 =3D igt_crtc_crc_new(crtc,
>  					   IGT_PIPE_CRC_SOURCE_AUTO);
> =20
> -	data->plane1 =3D calloc(n_planes, sizeof(*data->plane1));
> +	data->plane1 =3D calloc(crtc->n_planes, sizeof(*data->plane1));
>  	igt_assert_f(data->plane1 !=3D NULL, "Failed to allocate memory for=20
> planes\n");
> =20
> -	data->fb1 =3D calloc(n_planes, sizeof(struct igt_fb));
> +	data->fb1 =3D calloc(crtc->n_planes, sizeof(struct igt_fb));
>  	igt_assert_f(data->fb1 !=3D NULL, "Failed to allocate memory for=20
> FBs\n");  }
> =20
> -static void test_fini(data_t *data, igt_output_t *output, int=20
> n_planes)
> +static void test_fini(data_t *data, igt_output_t *output)
>  {
>  	/* reset the constraint on the pipe */
>  	igt_output_set_crtc(output, NULL);
> @@ -212,7 +212,7 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, color_=
t *color,
>  	int *y;
>  	int *size;
>  	int i;
> -	int* suffle;
> +	int *suffle;

Style fixes should go in separate patch.

> =20
>  	igt_output_set_crtc(output,
>  			    crtc);
> @@ -242,13 +242,13 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, colo=
r_t *color,
>  		int n, m;
>  		int a, b;
> =20
> -		n =3D rand() % (crtc->n_planes-1);
> -		m =3D rand() % (crtc->n_planes-1);
> +		n =3D rand() % (crtc->n_planes);
> +		m =3D rand() % (crtc->n_planes);
> =20
>  		/*
>  		 * keep primary plane at its place for test's sake.
>  		 */
> -		if(n =3D=3D primary->index || m =3D=3D primary->index)
> +		if (n =3D=3D primary->index || m =3D=3D primary->index)
>  			continue;
> =20
>  		a =3D suffle[n];
> @@ -306,10 +306,10 @@ prepare_planes(data_t *data, igt_crtc_t *crtc, colo=
r_t *color,
>  	create_fb_for_mode_position(data, output, mode, color, x, y,
>  				    size, size, modifier, max_planes, &fb[primary->index]);
>  	igt_plane_set_fb(plane[primary->index], &fb[primary->index]);
> -	free((void*)x);
> -	free((void*)y);
> -	free((void*)size);
> -	free((void*)suffle);
> +	free((void *)x);
> +	free((void *)y);
> +	free((void *)size);
> +	free((void *)suffle);
>  }
> =20
>  /*
> @@ -331,7 +331,7 @@ test_plane_position_with_output(data_t *data, igt_crt=
c_t *crtc,
>  	color_t blue  =3D { 0.0f, 0.0f, 1.0f };
>  	igt_crc_t crc;
>  	igt_plane_t *plane;
> -	int i;
> +	int i, ret;
>  	int err, c =3D 0;
>  	int iterations =3D max(1, opt.iterations);
>  	bool loop_forever;
> @@ -349,7 +349,7 @@ test_plane_position_with_output(data_t *data, igt_crt=
c_t *crtc,
>  			iterations, iterations > 1 ? "iterations" : "iteration");
>  	}
> =20
> -	test_init(data, crtc, n_planes);
> +	test_init(data, crtc);
> =20
>  	get_reference_crc(data, output,
>  			  crtc,
> @@ -370,7 +370,7 @@ test_plane_position_with_output(data_t *data, igt_crt=
c_t *crtc,
>  		igt_output_set_crtc(output, NULL);
>  		igt_display_commit2(&data->display, COMMIT_ATOMIC);
> =20
> -		for (int x =3D 0; x < c; x++)
> +		for (int x =3D 0; x < crtc->n_planes; x++)

Here I am not sure if this is proper, test specifically count 'c'
so this change is imho strange, but I am not KMS dev so can be wrong here.

>  			igt_remove_fb(data->drm_fd, &data->fb1[x]);
>  	} while (!err && c < n_planes);
> =20
> @@ -388,7 +388,8 @@ test_plane_position_with_output(data_t *data, igt_crt=
c_t *crtc,
>  		prepare_planes(data, crtc, &blue,
>  			       data->plane1, modifier, c, output, data->fb1);
> =20
> -		igt_display_commit2(&data->display, COMMIT_ATOMIC);
> +		ret =3D igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
> +		igt_skip_on(ret !=3D 0);
>  		igt_pipe_crc_start(data->pipe_crc1);
> =20
>  		igt_pipe_crc_get_current(data->display.drm_fd, data->pipe_crc1,=20
> &crc); @@ -402,13 +403,12 @@ test_plane_position_with_output(data_t *data=
, igt_crtc_t *crtc,
>  		igt_output_set_crtc(output, NULL);
>  		igt_display_commit2(&data->display, COMMIT_ATOMIC);
> =20
> -		for (int x =3D 0; x < c; x++)
> +		for (int x =3D 0; x < crtc->n_planes; x++)

Same here.

>  			igt_remove_fb(data->drm_fd, &data->fb1[x]);
> =20
>  		i++;
>  	}
> -
> -	test_fini(data, output, n_planes);
> +	test_fini(data, output);
>  }
> =20
>  static void
> @@ -430,23 +430,23 @@ test_plane_position(data_t *data, igt_crtc_t=20
> *crtc, igt_output_t *output,  }
> =20
>  static void test_init_2_display(data_t *data, igt_crtc_t *crtc1,
> -				igt_crtc_t *crtc2, int n_planes)
> +				igt_crtc_t *crtc2)
>  {

This change, dropping n_planes in favour of using crtc's should go in separ=
ate patch.

>  	data->pipe_crc1 =3D igt_crtc_crc_new(crtc1,
>  					   IGT_PIPE_CRC_SOURCE_AUTO);
>  	data->pipe_crc2 =3D igt_crtc_crc_new(crtc2,
>  					   IGT_PIPE_CRC_SOURCE_AUTO);
> =20
> -	data->plane1 =3D calloc(n_planes, sizeof(*data->plane1));
> +	data->plane1 =3D calloc(crtc1->n_planes, sizeof(*data->plane1));
>  	igt_assert_f(data->plane1 !=3D NULL, "Failed to allocate memory for=20
> planes\n");
> =20
> -	data->plane2 =3D calloc(n_planes, sizeof(*data->plane2));
> +	data->plane2 =3D calloc(crtc2->n_planes, sizeof(*data->plane2));
>  	igt_assert_f(data->plane2 !=3D NULL, "Failed to allocate memory for=20
> planes\n");
> =20
> -	data->fb1 =3D calloc(n_planes, sizeof(struct igt_fb));
> +	data->fb1 =3D calloc(crtc1->n_planes, sizeof(struct igt_fb));
>  	igt_assert_f(data->fb1 !=3D NULL, "Failed to allocate memory for=20
> FBs\n");
> =20
> -	data->fb2 =3D calloc(n_planes, sizeof(struct igt_fb));
> +	data->fb2 =3D calloc(crtc2->n_planes, sizeof(struct igt_fb));
>  	igt_assert_f(data->fb2 !=3D NULL, "Failed to allocate memory for=20
> FBs\n");  }
> =20
> @@ -480,7 +480,7 @@ static void test_plane_position_2_display(data_t=20
> *data, igt_crtc_t *crtc1,  {
>  	color_t blue  =3D { 0.0f, 0.0f, 1.0f };
>  	igt_crc_t crc1, crc2;
> -	int n_planes;
> +	int n_planes, ret;
> =20
>  	n_planes =3D min(crtc1->n_planes, crtc2->n_planes);
>  	if (!opt.all_planes)
> @@ -494,7 +494,7 @@ static void test_plane_position_2_display(data_t *dat=
a, igt_crtc_t *crtc1,
>  	 */
> =20
>  	test_init_2_display(data, crtc1,
> -			    crtc2, n_planes);
> +			    crtc2);
>  	get_reference_crc(data, output1,
>  			  crtc1,
>  			  data->pipe_crc1, &blue,
> @@ -511,7 +511,8 @@ static void test_plane_position_2_display(data_t *dat=
a, igt_crtc_t *crtc1,
>  		       data->plane2,
>  		       modifier, 2, output2, data->fb2);
> =20
> -	igt_display_commit2(&data->display, COMMIT_ATOMIC);
> +	ret =3D igt_display_try_commit2(&data->display, COMMIT_ATOMIC);
> +	igt_skip_on(ret !=3D 0);

This one looks like a change in behaviour, not a fix?
The intention was to skip unsupported plane combinations instead of failing=
 the test when the atomic commit is rejected.=20

Regards,
Kamil

>  	igt_pipe_crc_start(data->pipe_crc1);
>  	igt_pipe_crc_start(data->pipe_crc2);
> =20
> --
> 2.53.0
>=20
