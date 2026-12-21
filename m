Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58211606A687
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FHXpqsrj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0BDCB10E4A7;
	Mon, 21 Dec 2026 15:47:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3D67910E126
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 15:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797867968; x=1829403968;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=brZGsZK32VjIUIBx6Gh6kRnMi9H6izEHzGkWJcuN5Is=;
 b=FHXpqsrj94W6NGS1RfCrQLKW7VqxCWq+uIhR6gnUlEebbMBOTX3drtnQ
 GvGmcPPbdD8h1MAzOl/xXP3ukpmULe8/f/2GTdaFTIcCnNeHOKzmK2fRX
 OyXMGtbiDrVBPhgfRz+keIJVRVklH5BzjbzU1eIr3ZFBf1tH+P5q3RXNO
 NxpktuffbJUCssTg/bL8t533oh/Y8HxDp1HLhgBLDZblAoTTHilT7vkZ/
 rDBSnh+XnwtNHhpo3lFnD7fiX2/ZFenS87Q5AfyduvXPIDAzSErLh9E+/
 lFRx0N+vG0Feb6BGf+KrIyPjwf/zm/ARScsSmCwUwjrVgDPkoONfJcLBU g==;
X-CSE-ConnectionGUID: tzOUthz/SOmmXIcJNdhPEg==
X-CSE-MsgGUID: sbKS/ThfR0yZGUV5wTTWTg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6818306"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6818306"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:46:07 -0800
X-CSE-ConnectionGUID: FYtN09jbQwaNmJ98FJ2KLA==
X-CSE-MsgGUID: xtx1Xgn5Qwe0Xtq2rqTkaw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18658201"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:46:07 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:46:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 07:46:06 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:46:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dQgaWmHC8cTdY/bI3iBDwxAgIm75Oh5IjaRxcxVEHCwyh68zqhx/ycUy8xS5GQ4QYHKhbZYe+pYx6C+ISnhl+Q0dnuVKvoBSEmcxEbHjwBEGH2VnlZsFad5wylZpiUZYyP3OJefp3NQcPYWGUjQLiq/PxgJBWGgDqCBjPb3G/kys1QLWfvXvnGo4T8ViNIOUZ0MM/5QTnsWQV97TuLrD3ZO2MHIWtfXj9oHNDxKiIXJn70+XA97MUwTFTsBXbE46/QoSovnu4xpSOfWNm/99F5AyKO2PNtusl9UOPa0Ni/OEj9WMP0apzmU6XPaC2MksvHtbNk2PTgQ3X+RejfUNhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=brZGsZK32VjIUIBx6Gh6kRnMi9H6izEHzGkWJcuN5Is=;
 b=psU4eItT4bXbMQKpHMVFu5aQ+EpUsl3d4AUKxKuCUbJhshKA+OO20e7IDdi8munCA7sREdCOeaR4nR09HdifrT7viDnXUu2YjgLADGoJLiZ7JYTLoWXLLi55/uCHvqknn7gFsbXbXaJGR7NQWivf9cSDFZpYPYw/phu9Km2bVyWtPHqgZU9BC5lXWpDDqjcNxE31vj+C7b90wZq2hRb+ktoC/uvI4oo9Tv33heHiPECCDXN9dMEId0HkHfNS9PFHke2Mw+3q6c17p8WJV+bXkaDZllNq062RSCXWt30p6BoUSzuQVNwxjagu1ChbzKlBE2+wfVmUwyrcNvCZmc7STQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH7PR11MB6053.namprd11.prod.outlook.com (2603:10b6:510:1d1::8)
 by SA1PR11MB9635.namprd11.prod.outlook.com (2603:10b6:806:4dc::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 15:46:03 +0000
Received: from PH7PR11MB6053.namprd11.prod.outlook.com
 ([fe80::3e15:8d62:5e58:a513]) by PH7PR11MB6053.namprd11.prod.outlook.com
 ([fe80::3e15:8d62:5e58:a513%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:46:02 +0000
From: "Samala, Pranay" <pranay.samala@intel.com>
To: "B, Jeevan" <jeevan.b@intel.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>
CC: "B, Jeevan" <jeevan.b@intel.com>
Subject: RE: [PATCH i-g-t] tests/intel/kms_psr: Set operation for cursor plane
 subtests
Thread-Topic: [PATCH i-g-t] tests/intel/kms_psr: Set operation for cursor
 plane subtests
Thread-Index: AQHdjq2+kok4klMWF02FlGMrE3U2/bdnpxkg
Date: Mon, 21 Dec 2026 15:46:02 +0000
Message-ID: <PH7PR11MB6053D8F44517D9C1E827D31BE7592@PH7PR11MB6053.namprd11.prod.outlook.com>
References: <20261218050531.1172083-1-jeevan.b@intel.com>
In-Reply-To: <20261218050531.1172083-1-jeevan.b@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR11MB6053:EE_|SA1PR11MB9635:EE_
x-ms-office365-filtering-correlation-id: d062c5ff-edc4-4063-092a-08df5f798470
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|261021121427099003|10067099003|3023799007|261022113327099003|261022105027099003|261028144727099003|261026121527099003|261102123227099003|261026140227099003|11063799006|56012099006|38070700021|22082099003|18002099003;
x-microsoft-antispam-message-info: eCCqRqldHALN8HrOYLLTAdS4G4wN0BOddsdW4GPtXPTfKymJ1tBdglMuTTecYWr3fLqDv6PZ26Cxhu1cmHUnYtjjD5hEwURaG/mjaELxo/wOx3TY1vRDrkIXY+o+G1B8fyPvvOnJ/1OJpvF5417EiMCreO9XvCTd5B+QIqsIFhzhl0Onm04YEIqyprQG1dIYYfc1hlzjH0h8r7CFVxh8/ZWieeh0Y1OjvavDLjdgWFqPra9rwIvbZxsZAGbvtVNibep708+WyJGn/SzyC5CiQG4aePJDq+xCBQ0DYmPHJtR9qIvZ/6x51aeWtXpqRBOSdtcT7wQOO8JP0m6ab8mamxQujuOywuAAjEsqm1yTsGKFm1F/1pElpssL+thVMfXcN4sefg+5zawxwaQolG0F80UL0EIX0XOcNHL7WphCsGIjEMYab5Vi5qAsRw+y4X4536VZV6U0iCKd50vnzEWsQ/F2YjI7f8bx5BDZcLYM7Hi6OJq+i/M6ivz+H2U+UVF9yQk0//ktmUN/bD0cbHWqHUOzyl0+HTIa+F6gA9uaVtxa0t9fdiGz6gAtdSuibHMg5Fw/4+RUItijmfI1tQ0ZIoVIswU9acat7fk4+NqZFgtCp63qoDAdlmuVwpG+Y3Uip4yt9Wgimxe/LHpJGioLvpb+wKZ6y4YM8dWwXByRHHgvBuz+CIZYEyX/BWVbtt40SOXd06IycTtlgHfvSeGwhvN4P7Ktz39GHEX7tYZz/qQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR11MB6053.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261021121427099003)(10067099003)(3023799007)(261022113327099003)(261022105027099003)(261028144727099003)(261026121527099003)(261102123227099003)(261026140227099003)(11063799006)(56012099006)(38070700021)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?XbAoxsSomGgDuNsNd5x9lOGyC50026FLnY7/TxZDmBEaWdM45TXZ2v25O2qd?=
 =?us-ascii?Q?zBitfNyjN6U0G3w+uufkk6UQ44cHT0erTa8HT+K+F1Y2ypgAYt+c7dQLBdOh?=
 =?us-ascii?Q?GMRJRdVGzh4tb5FQLjouzS0C4R9aSXbtrVhmrh5Me/+oDjgICyBdQx4c+9T5?=
 =?us-ascii?Q?DpAF1h9nYm/6GhgcCg9wJ+LMvAGK9vwm0+fqbcNILs2uJ3DNMbldRlYsf/DG?=
 =?us-ascii?Q?0ivzS+YEcU2yg3+7QjFUfq0HqM3CAO4fj45ZAlQYisnj0tpTlISsXfRh79yb?=
 =?us-ascii?Q?oh1BfVRLJdQyh91TBGoh3BDBx4PhDJNtXy3tnYIxPtLLIRACfy0TTwpg1zqe?=
 =?us-ascii?Q?VRwHDPnJ0Poms6KNQRLawwTs2PLQaBIKxbnripnQOrTlbQdM+AR29ajm1Etu?=
 =?us-ascii?Q?zxHE13/lAuIUtXZgpCHUBUT0dCXbiJgG4gClty59VLtIH/WPPQHHwJROwe+J?=
 =?us-ascii?Q?p3tLm7kxzsCXWIkpW5vJVwT/kAhNuHDL1awCIy5n9z3Cnc8kplnPU3E0L571?=
 =?us-ascii?Q?//53dWsgp5se3Dnkvc7y8Txh0rkyvaTVcCNDhc1yjlgFa+DLIGAI/HfN4NsP?=
 =?us-ascii?Q?3VV5/iWvdYoHLeks6pG3dOfP8CeOvWmIG90Hkf2GhDpr4Owy2+Nme+O/ZRUU?=
 =?us-ascii?Q?NvR37lbDsUaLraR27MAy91YIRzO3zCPo74VheLQljVLDXU9j0pAjZaZ26F9W?=
 =?us-ascii?Q?DiWsb2MZxnNaM2j1vB1Srz8i9cRGF9w9igwLuLRBHhDe1F8H8A5ORvofqIlk?=
 =?us-ascii?Q?LaIzW3Vg2vCRQXj9MjiQFZWXP6K/V4b7gaJX0Q3jJYTWryAJDLRkap9VK4PX?=
 =?us-ascii?Q?BBPjFAoqtFLvB0P3mLHU24FffUQvDWc/HoQ97dtZZ8qzHaLd70PNIATuXcaq?=
 =?us-ascii?Q?CY9e0Gxp8rNqWR5sdeYRrApiSGdR4vK6FZEmxAZduP9fj5uQVAXo81JnlqPH?=
 =?us-ascii?Q?sOQFAljFzjC32tcDwPyp8GEce1avNlvXyitDKHuCkBr3RdmwM/0rjS9s7Tbg?=
 =?us-ascii?Q?vlurLfZBCUALCVeVXKuIwn+td/+CmysZTSfcrpG1NWOAcBeEewml1lGYzR2U?=
 =?us-ascii?Q?Wo59lrVyLQYZ72ks3oxAbhbl6r3cK20m2hcou5UwEuE2QXviTaTgzD5Yyl6s?=
 =?us-ascii?Q?FSqNpG4drd6sVSzMWEnEjhKWsO18xhIQs4e+fkM8Cq2gtOMOOqcZO7OinQWS?=
 =?us-ascii?Q?wqxIxqlBXQNSel3ZBGh7kGOuCEF/C+HhhQDzlATlFdzZYjdTp8YqcikBMDgQ?=
 =?us-ascii?Q?s7E74nv1gdvAB8C3j/I3wUyoAFj1gKrpA4g9mbrViuP66NLQj8pXnYjFTnyO?=
 =?us-ascii?Q?TxBg7qbHHvz2GALMnArlKAWY3ebE4TOjerWrlghWjCP9jOyKuAmEDWk4jun9?=
 =?us-ascii?Q?O4je1dtf1q0K39JSgeAwBRhicKs+PiZzE9fah3Hh0BFPQ/CRFbqXiMurOCFI?=
 =?us-ascii?Q?Yo2Al6swXjlwZ+LQIhaTH1CHLyqIE4V+9rl9OaL6XaiB+6xBrteTDdf4foao?=
 =?us-ascii?Q?7KnYL2GRd+umPOBgkwod/JQOig5DU75/c0FhufWGTAQyMvk9dFlnkB2uCUL4?=
 =?us-ascii?Q?iXPk0FbUEBCjs2qwSgek5JOzZPw3ltKwIicm7E+jO4Kf0qWJL28NizhoaOxu?=
 =?us-ascii?Q?6jGfWpdG5hSLDavoNGWPeH7jYvD9cWyAjYBVwDLay1iZ2VKlNJ8uJ4LChRG7?=
 =?us-ascii?Q?0HqG7mVwaZMxKBOkt3Yn5TPslM6m6HwZYiCEUGmN29g/a29btnKQr6Jvc6F8?=
 =?us-ascii?Q?Vq1A9Po2kQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JIaLDVtHpoEPJaSjaYU2bXg/PywHLDWaBb/YiWXFece6wlWipz5gD7VNNyNTcxRACmxPkZe/fR1uHVwyCTs4OdXGTb6iitpAjHoN6iWwR9S+oqfSBk8xNDZceA9bGEz1gZmerbmsSdnZLPkGvpYm1NSALsM67rU2uOQlHXn8r19jdYjKTmpn51U4xjUPpVOGkyP6JoBbSsiQz890lmXk0rrtkgkY0/UB0qQrlAk86uraxWu2WwDzcDRq2PBe5aVXvU8MKFQ4sCHquNRBZVD/c8kJ0k1uNSvyEdCI2vE23vLZm2/MmCikB+T0CemlGy0Ixp56u3H69iHpkgLd660WVg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR11MB6053.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d062c5ff-edc4-4063-092a-08df5f798470
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 15:46:02.6964 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5eoxpRAWELE2FfqvGz8oPWDtvBQZmBqYTQOCpf+BPQZ6m0+kkSPri2KZHA3ibkos7YARmjv1qGbtp6s28psIVw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9635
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

Hi Jeevan,

> -----Original Message-----
> From: igt-dev <igt-dev-bounces@lists.freedesktop.org> On Behalf Of Jeevan=
 B
> Sent: Friday, December 18, 2026 10:36 AM
> To: igt-dev@lists.freedesktop.org
> Cc: B, Jeevan <jeevan.b@intel.com>
> Subject: [PATCH i-g-t] tests/intel/kms_psr: Set operation for cursor plan=
e
> subtests
>=20
> data.op is not set for the cursor subtests, so when run standalone they
> default to PAGE_FLIP and never exercise the cursor plane. Set it like the
> primary and sprite subtests do.
>=20
> Fixes: 9f684b1bfebd ("tests/intel/kms_psr: made test compaitable with pr"=
)
> Signed-off-by: Jeevan B <jeevan.b@intel.com>

Changes LGTM.
Reviewed-by: Pranay Samala <pranay.samala@intel.com>

> ---
>  tests/intel/kms_psr.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/tests/intel/kms_psr.c b/tests/intel/kms_psr.c index
> c8e3ed2e7..2456553e2 100644
> --- a/tests/intel/kms_psr.c
> +++ b/tests/intel/kms_psr.c
> @@ -931,6 +931,7 @@ int igt_main_args("o", NULL, help_str, opt_handler,
> &data)
>=20
> 	igt_display_reset(&data.display);
>  						data.output =3D output;
>  						igt_dynamic_f("%s",
> data.output->name) {
> +							data.op =3D op;
>  							data.test_plane_id =3D
> DRM_PLANE_TYPE_CURSOR;
>  							test_setup(&data);
>  							run_test(&data);
> --
> 2.43.0

