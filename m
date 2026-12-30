Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D74606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 03:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eOPmssBl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60A2D10E25A;
	Wed, 30 Dec 2026 03:30:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C64F010E25A
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 03:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798601327; x=1830137327;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=OT4TKGNeKGEY1ZdLacjcqW30ktXISb3EIc9Q/9oRbn4=;
 b=eOPmssBlEbnSR9UFrYWg0TNRagBbECUyDGdAY2rqhXQTwyGwmw9pWaZB
 Pu1ZqsEHduE/lob9gFORt+V8UblGotaW000Qkg5Iv1EyB0iy24Zi42UDq
 2hwg6Npygj5f5iQ9S2nIIdD38sKE9YIUOx54e+C1DFP8tONo9PBCzNNlS
 VJK9wuFJowRe9lsdqpCeIoFBzFizKM9CfCf82mSmoOlA6KrBRaam9yclJ
 F+Fvhy5DVWlpiAwm1A4X9tv06dbCHbxs87ynMmd3mjzGmOXMzdlGWyKc6
 68b5Oys9Npu49gJU6BGPxrThuYCBj22xd1iZAWngkNZ1P/X1o3zVvREtl g==;
X-CSE-ConnectionGUID: rvnH69PgRyekaLTUXSfzNw==
X-CSE-MsgGUID: RDAaB5oIS9qMI+ZPbkgZbw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7516920"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7516920"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 19:28:45 -0800
X-CSE-ConnectionGUID: G2dZ+11jSiezStctZ+fJaQ==
X-CSE-MsgGUID: S6+BB2NnTHy+9GTbz36nFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="22542954"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 19:28:44 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 19:28:43 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 19:28:43 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.24) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 19:28:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BT9pfLaQhHfvjTj2IMG+dcLcoF+qh4CbUeixFA/UY5b7T+KTyUtnHprhDRh4nwfMTIj3R44AY6WS4StF/ITjaoKJKh0WgqTTFZM2yxshGQBNis2uxOCCy5plYGtfmCNQn7lRg9vTFrrEu28eYnIu2OYqh4fnctHICpeyo/LD6p+WhAI9oKwBaKRHw2PhHpRkhsRZUmK5hyYjjFH3kqqq1MUjsJ5v4YMeNmHT2LPB3WlfksAe5wcNz9S4J1Al3UW0Aqx5LWncu23ilPg4jbdNXJUmwdpOfbJBR1to/frMkFctQl7uQ7YYx6mjVmOpsQgOSE70MxLpu2IdzRZsOqUsmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OT4TKGNeKGEY1ZdLacjcqW30ktXISb3EIc9Q/9oRbn4=;
 b=bgEBuPhZG+Fo8pTcfUwnLI5wIbyZ9ErtO2tOshueEjpmOnP4+vr972N8JQ0W5KSPwxbhqugzhBmIfl5DMSkwxcC+2WzIpzhLsNmZaTp7OjFgti3L4sMBcIzlwbRlSq4qPp2sFrNopqCHZm1SFuOG0JOrG5TsjmcxwC3sDsEIIepAIoGNG95Bx3iFjNC9ku4bsY65/+3wwq6dshQdLmZ9hqohHxZZ/p7V+5RCu3rQtAi7mjRhS4j0QSWvRUZ8FWG5rbVVTStJ5pae/AhDgbiKIJ2qZcEVCJoxbpCUVD/tUPLHAaS8A4KjI1xO836L3Ahz4vBYSlyLmUmz5yNewTBHaQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA1PR11MB8175.namprd11.prod.outlook.com (2603:10b6:208:44f::12)
 by LY0PR11MB447909.namprd11.prod.outlook.com (2603:10b6:404:214::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 03:28:40 +0000
Received: from IA1PR11MB8175.namprd11.prod.outlook.com
 ([fe80::54ac:6bdb:ce41:3768]) by IA1PR11MB8175.namprd11.prod.outlook.com
 ([fe80::54ac:6bdb:ce41:3768%4]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 03:28:40 +0000
From: "S R, Avandhica" <avandhica.s.r@intel.com>
To: "Nikula, Jani" <jani.nikula@intel.com>
CC: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: RE: [PATCH i-g-t v3 1/3] tests/kms_plane_multiple: Fix plane count
 and shuffle bugs
Thread-Topic: [PATCH i-g-t v3 1/3] tests/kms_plane_multiple: Fix plane count
 and shuffle bugs
Thread-Index: AQHdfi2aulFpPWc59UmTzrRmPJ5hJbdBm0oAgDOD6rA=
Date: Wed, 30 Dec 2026 03:28:40 +0000
Message-ID: <IA1PR11MB8175AA4856347623CB265E90B120A@IA1PR11MB8175.namprd11.prod.outlook.com>
References: <20261127051010.937287-1-avandhica.s.r@intel.com>
 <20261127051010.937287-2-avandhica.s.r@intel.com>
 <ad0199b47d9c09a0216078c7c53822f003863bfd@intel.com>
In-Reply-To: <ad0199b47d9c09a0216078c7c53822f003863bfd@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR11MB8175:EE_|LY0PR11MB447909:EE_
x-ms-office365-filtering-correlation-id: 7b1bf2cc-a19b-493f-5123-08df6624ffbe
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|38070700021|10067099003|261022105027099003|261009223027099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|11063799006|4143699003|56012099006|3023799007;
x-microsoft-antispam-message-info: /uOUg5e0srXUvr0qljezdq2GWN23Yk4b/pi6bNtCw311wdlEm6Soz7JYknXmWotIL7t0pp1/cIfk8kq4S5dNQVPk5nXcC7b9neYA9gy/jAC83sTkdgckc51roNCf1zyez/TFv99h2FxSGLNVJ6DcmNSwuFel5ZVKbkxKBJ0LuIPmAvobF4kFd/F/a7Y1/GKrLVOc9GvH9xh9QoOhHZimmKE4gG/wNx5ZtHtvlVUfRyRI3vKyAe13L/7UloAtblpWKjjzDbID7iIfY0y/0U1zujskWPriBXgsqDUlBbLLCl3Er+wCeaO5HIQpZs+L7tBsILwRtAyV8xs8U/oARjfqZDg+P0OpKgXQVZG2nLb1ENmCycb/0xykgHzM21PWQ+0CVGSSvfvIj3urjxvPO4lUm20NKu1VkuBpbeKNRRzPy4ob9rTVK43/Yzm2vB1kYThZkUJxe7/FLqWOXKdhkjUFnpSK2K8UYEj/4LIiy71UzBDeLukj++kSV9gn78LDbZ7nuqg5aaJo3vMfVg488qgVQmZ4C4DnQviC28H2uJrDZhI8oXOIzSYXojPg7LsBWtpCy6WdZzWLHrHmfy/Dbb6XckPPaqVN2ziBi+KhTLG6jn5MqiB8yjLS2AnJ36BBbvsiMG5o3kiCLGG0m0yf02U9ACz+0xT+4ESMPdBEBaJRxuxg4KVPovTa5XC6BgQAqHdSJg2+wsQ/TLHGnYKjXsCebUhWQSAjqbOyGQybWrEGvUE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB8175.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261009223027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?VvcupPP99aycKTvUhh4btdfqe8K1aobUsa7IY7S0B95UG9zgvs5gukzFmQAI?=
 =?us-ascii?Q?9uJ9pDbPfANL7StTr+7w4vH+HNhNw5hkAERsRI7I07w9x7d1mm2Na4rz/CQd?=
 =?us-ascii?Q?CQ72VymT31u8cvkOJ6+4l0JYdcrkft0zegWSyCprvpPULs069B0drduW0BQb?=
 =?us-ascii?Q?IVpH7TGv4GZx7SXoAisFYa47LVYUt4V6OGvBzdKcucjErTDWRxIK+Uhdc8Ln?=
 =?us-ascii?Q?Z4HEBXwhGAyGjPa4Pl3cBLEM10P3PpBTSw6A7/9Cgkf+Qw01ZbpeUAiZ0GEH?=
 =?us-ascii?Q?r+P23ZlFyZlCfdiUs+EhY3+GKiSBIVeiffAU9ddvxG/FBJsJv97BAYPE1cp4?=
 =?us-ascii?Q?3VDSpo3m95Fb+UesIWflTs4e4LxPKwM88dKZZLZ5y2Jy5n50cLZtrjnKsEFX?=
 =?us-ascii?Q?MzxCIrR9DQlrpaF3dS7qStsQRXY8OH0t5QgLOuNJCSFCaon9Pdg0I55m5Ni7?=
 =?us-ascii?Q?2KRT5foJD1OfJZPXpfg5TuYD9bWXCxbZGl8c6CPvAWOevu9nKTWU0q9VaS/u?=
 =?us-ascii?Q?Sh9wGpntq+4XYwy894EDq+BpFpMgiFYfWNV1u8iyB15ihRnm+1fQt5seL6tN?=
 =?us-ascii?Q?Bn/o7eaDDR5r8aGvHvnANJovSo9SDS2eeADUcqadTIiSVwzF7NcwQP3r2lXd?=
 =?us-ascii?Q?MATC3CrhESIHLStgosb1cFrxQK+5mD9q/xlTNh+cll098DdRFzZ6+DBmm5rd?=
 =?us-ascii?Q?Iktg7D5n6u7gKnRjbNmwqnZbPKlrfDBTvrSuj7J47RcnIvHrhUCRVSzLtrkQ?=
 =?us-ascii?Q?xdKJz78totLN2gZBh7Pl4DHD1OTyZ7KWfszzpPbwmqjzqINlSnRhiQ1M9P5g?=
 =?us-ascii?Q?W/WzUOAcNbpbx054XaPTnmnbkiphtYZEcfkdCZk6FllPbij2IaExXIjWe41I?=
 =?us-ascii?Q?vbvox49+i0gSeLAht0VFYy2y7F1o3eXUF+6doJp4yztYaYZxNG9+7wTzOPCL?=
 =?us-ascii?Q?1j+8JSiXb5EQgrFGbD0ZQKcHOMDCBaI0+lAb8fPI14b89ZGxKMmXBpkp3djL?=
 =?us-ascii?Q?IreFUy5bOMFvhdoxQdRN9oqd3AQjZ/rtrA60pyPj1BK4AitBoFBjhC3FFEjm?=
 =?us-ascii?Q?QNIpdlhmTTLX2sDbiBRg1+9IVpB+87kZl4hsVqG1GMq8fwkI8pZqMIk5q/Ge?=
 =?us-ascii?Q?H7e3VSIV+rTJuB0HyIUad9wnbM/ssPodAzVtGUbCN5sxfHu08jAywJtOPuoP?=
 =?us-ascii?Q?hlekac22dURXJPqjilV5y2T4w5JzZufZAMEZ/fd39RhbFdi9qk5MvQBvgUkL?=
 =?us-ascii?Q?UgTMKIgFB7fEjNuWi0ElWfkwBE5rWWVT2JP5ga7jspdnLi31um6cnm5dQMA0?=
 =?us-ascii?Q?AJBGIQH7p1d0guz8D783ZKt6QEQmXwT3r9onj4Th6uewNabSpQwclJ4AbQ/k?=
 =?us-ascii?Q?D1AnOqVHItRvqlp8eo/y25PXd8ixLQ33gbQR7dDpu2PuRdHaXtLDkNZ6NyVk?=
 =?us-ascii?Q?EJkZGRKaADwc9ehfDDGRWE3dfnH9dMHQAufLzZKRiqF+vDVfmLPKNSUNSjzv?=
 =?us-ascii?Q?C+MB7vBEgTfUb1PgHfeQ1lYDxjZECW5/RnWK27tZCEve5azY4AVygHaubefQ?=
 =?us-ascii?Q?TXTgMGlVBIKpa3LKBDNBEQkba5aow+6yOMI8775mFBPM6XzlQ3n4FrDGtlws?=
 =?us-ascii?Q?QdsR5yNlrQkiK4aKJG2XQlola7JQG5d7t0z+aBCUDkE3ju8BQEILOX91Iwlg?=
 =?us-ascii?Q?p8sa08PN9zxNzDKJM7CMTmVvibeZdV36gWFffgY3NFxPl/Avd/CvP38MGWpm?=
 =?us-ascii?Q?0CKRkQ1/yg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ECrd++zIWHiX3xGjgX5Y7tpsPQZbpH0bjm8GkOW+ma1GZdpLog1/mMMKN7SjFqMwbNJ9n+nE0cgeRgqs/wYZA2lLwyjn8fTE0aQbln+FCStVYuzribFuPPrh3Kz9L/85M+4bXXpbV3x8y/FSjwqt5ItuFRC576pzZ1kfM/anU38wIdvSOXNH7Z1NwD1x5FY+8d9tn3IcPQtdp7kSRigMtbBIz+5nZsZGPBTvHRGG0qfsxDZ0VN5xhMPnPD0ERc2Mbc+MEQhKjY5zELr/DWh86EbbULI7xFDiCztQLP7e84TahTvyQYZGl9AvrsWStpUP22dC1FQ2IB5Jc8w1X6GyjQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB8175.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7b1bf2cc-a19b-493f-5123-08df6624ffbe
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 03:28:40.4898 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: O7mBvP92xkaS+OVUl3nYWezZCD/xBey+Rz7QfQD3jM8vtC+HBIaEaDseTlpfsyBWhDPpaeJjeBWDJn0RAE31Mg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB447909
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



-----Original Message-----
From: Nikula, Jani <jani.nikula@intel.com>=20
Sent: 27 November 2026 14:17
To: S R, Avandhica <avandhica.s.r@intel.com>; igt-dev@lists.freedesktop.org
Cc: S, Sowmiya <sowmiya.s@intel.com>; S R, Avandhica <avandhica.s.r@intel.c=
om>
Subject: Re: [PATCH i-g-t v3 1/3] tests/kms_plane_multiple: Fix plane count=
 and shuffle bugs

On Fri, 27 Nov 2026, Avandhica S R <avandhica.s.r@intel.com> wrote:
> Use the CRTC's actual plane count for memory allocations, fixed the=20
> shuffle randomization range and used try_commit instead of commit for=20
> unsupported plane combinations so that the test skips rather than=20
> asserting.
>
> v2:
> - separate fix and feature patch (kamil)
>
> v3:
> - keep fix for plane count and shuffle range as one separate patch=20
> (kamil)
> - use prefix for test in subject (kamil)
>
> Signed-off-by: Avandhica S R <avandhica.s.r@intel.com>
> ---
>  tests/kms_plane_multiple.c | 55=20
> +++++++++++++++++++-------------------
>  1 file changed, 28 insertions(+), 27 deletions(-)
>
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

If you're changing this (and in general, style changes belong in separate p=
atches) then please just remove the casts to void * altogether. They're unn=
ecessary in C.

BR,
Jani.
Sure, will remove the typecast .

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
>  	igt_pipe_crc_start(data->pipe_crc1);
>  	igt_pipe_crc_start(data->pipe_crc2);

--
Jani Nikula, Intel
