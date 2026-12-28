Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE7BE606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 12:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JW0C0mnH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 970F310E100;
	Mon, 28 Dec 2026 12:17:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B27A10E844
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 12:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798460185; x=1829996185;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Ufvd44bVLsUqg8YsP40zMENMEzWIUyQYwLwzDx57/4o=;
 b=JW0C0mnH9xpBL8Ban1yTa/D5toW5lnZFLyHVLr1N9w/CAWcHSQ8Hw5IJ
 An2w1qqpAuM7DQTuEIsFcBkSvrtlUDMUag0n5sKadaXMoq3mXSIGzv0jG
 T06TutRH1g/SxnHCM16nQNCXw1r3o55lY9KeNVxFzIlWWO3QtrMg3bY7V
 RjCGnL8M2vCa+TGSR5EdRaUjc70tEpV9Bl/r+ws4a4Dkj2q9bbBQlF9zn
 Mla1/0YQP4R3foKJMGs6Z9/OjY35PbhAt0WjNsdmuqKaINZIo+c0CbCZJ
 7Q1MSqG+PgDATWLIVDBk4LUPEuQ1zEO5WC4F7toDvGZi9+k/jyLA+vthl Q==;
X-CSE-ConnectionGUID: PYLEOgnOSp+w2ZHT1wuGVA==
X-CSE-MsgGUID: FC2JBj3zQ8aoBgxEv5jrcA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7316411"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7316411"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 04:16:25 -0800
X-CSE-ConnectionGUID: Lt9h3FyaQTy8eZdHaxOczA==
X-CSE-MsgGUID: YcQVAjHzSZOvbM0NJRrumA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20100226"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 04:16:25 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 04:16:24 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 04:16:24 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 04:16:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g5Ys6uEhoP6ILKx4jUT0SzD8jDvrF7gP6rYz1gSni1RIMrPjdylSCpZ5ug/h0UFCoWSg6WV6ckoMIphmmOrXPazywoOXCd5D1yaTt5lFR/SoOzeWCiX45z+tgwETNcFERx5/nQ1BBArcZwPKJ+4+br9JG9egGSU+jEBSILdCXzH3z9WxUiliRq9r0z0wnjOlBOH7vqfjrTOEdydS4nt/Ga2OR8sfZkCq4hkht4yIsNQEUIUYiDK+gzKa4JAJHTx7VJNSyTDcExLDyYhri134g120YCt+6wAmvG3y3LiiYPRPQCUWjNt9MHDdkdk1h/A2b8aAlSWNWF5ZXZs1V759MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Ufvd44bVLsUqg8YsP40zMENMEzWIUyQYwLwzDx57/4o=;
 b=fWi5pbvS/lf5zPQ8PQXr3aPOkvILVteLDniRZ9Um4lvZi4FuLb5kivIOoFNZtb7/upXOUnPxq43w2q/YVOtKk813KrsASIwpjSVAssSrwuoOkeT0wkjaJiF8ZepBnS4LuvI7BBnfoxGKngv5UtCVs8AqnYS+XUh1J/lY4wAGxEwIXwu9gUxzKADgIAW4bV/elVXsD8AfVyJiL+GuUE7LAU8LBCjJhAEvUfS1VguEWgfK/CzbfYD5k+oR+tref0jtsIuTMBe8JZCSvUoknD0Pj9YGuwSB4muatcuup9FOLZAaHRBcsAQrT36KnN44jnMd9cXFeuJ4MIporpEoKoMrzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SA3PR11MB808482.namprd11.prod.outlook.com
 (2603:10b6:806:531::20) by DS4PPFEDAA4523C.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5f) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 12:16:21 +0000
Received: from SA3PR11MB808482.namprd11.prod.outlook.com
 ([fe80::d76a:584c:afa4:9eb5]) by SA3PR11MB808482.namprd11.prod.outlook.com
 ([fe80::d76a:584c:afa4:9eb5%6]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 12:16:21 +0000
From: "Piatkowski, Dominik Karol" <dominik.karol.piatkowski@intel.com>
To: "Kempczynski, Zbigniew" <zbigniew.kempczynski@intel.com>,
 "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
CC: Kamil Konieczny <kamil.konieczny@linux.intel.com>
Subject: RE: [PATCH i-g-t] runner/executor: restore errno after system library
 function call
Thread-Topic: [PATCH i-g-t] runner/executor: restore errno after system
 library function call
Thread-Index: AQHdlsRLrI4y8mW66kCv2ziL72pR27dyXFIA
Date: Mon, 28 Dec 2026 12:16:21 +0000
Message-ID: <SA3PR11MB8084821424F8387A369014FF26D922A@SA3PR11MB808482.namprd11.prod.outlook.com>
References: <20261228120918.4001076-2-zbigniew.kempczynski@intel.com>
In-Reply-To: <20261228120918.4001076-2-zbigniew.kempczynski@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SA3PR11MB808482:EE_|DS4PPFEDAA4523C:EE_
x-ms-office365-filtering-correlation-id: 4ff56865-de48-4d3d-b7ec-08df64dc6246
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021121427099003|261026121527099003|261102123227099003|6133799003|11063799006|56012099006;
x-microsoft-antispam-message-info: GYYhlynx71Mt4mDFyK6R6ptkIp8FdbjXv1dFAqmAeZBlZLw6ucg3XQvJQcNdCpmBpPE5Q1HX3dG5g0LzEkV1mx4Hq4tn5u7xPUHM1AJ2zFSZ3+hFEPRAkyhTSrG98gmASsUbuBGpsEkNHk0skmSHwYdHDOP161+DcnUzjeTZV86Iizg+P2yxH/dJzwVIac5xoVZio7TUD7w/yl+HpSY8SngdHEyHK6SVgtMF+zlkJ15OLIyqiI7SL8RYZf18t4WOvkQwKGZ4Gy1hrzeYzkldAMvQMEnrCoBN3qeV3lJhnjIfOijjko5FEBHS9zqWClZuEv+OBGJFNebPrZr1bkCE4BG4Kr3GDAD5quXajFFeFrFb9lCCf8F6GGVw2+3nQh9M2VKKle/2dD0QivJEWy1WexXOU9KKJTvguu+ExXPhSeidV7U5qjQVQdUXMbZ9gGe9CqLNjgLrkXHfmTYsAL0AOAddv2/696umTkzbru9DN6Vi+PDlhd57hLv1PAayz8aX48VG53YBE5F4elfsnsuPYoqpEV+to84xokWdjCwV7/2SkWEyq0mgFHQR6SIMRitAyQjJ/Z5PmlDbbqvwPBuOn8NZrtK9Aml//5jH8WLNbHGzXba88TdYG3VRcaqPWAgZ35+dKrmHQiu8N1CgR1tottXdUqKLBjJZdCqd+DaRcfDRYojnrRhlGKOQDF6eXXus2+1fWlmksFH90F+8lnigX3rVviRdVya8KGDgmQndbs0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SA3PR11MB808482.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261026121527099003)(261102123227099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-2?Q?5mVIxk74/AWz8VKYtRT5ahiLJfpNU1Y2KzKFmFUK9MonHCbiDUht0D0Jbi?=
 =?iso-8859-2?Q?nQ19benN0iO1in7engeSPe6pxFTvtxUxOfEMPRUqein0BpPXz5KStPlZUh?=
 =?iso-8859-2?Q?P5aOfmMB2jodPS1z7pfXSxPd5BaMpNx4oyIyXPWVzXJDISA2R+u50jI10S?=
 =?iso-8859-2?Q?+18IcV1xvl5+yB0P1iAdY8WBRYzHAPfL03Ra6fVkiloijvjZ51AF+az9iN?=
 =?iso-8859-2?Q?fMn1xh6JYYSMJhqgTEk/Fm0joxLHfXNZA1wF8Li9K/M0E7S6S6eF9Ig7aL?=
 =?iso-8859-2?Q?RQLhfPUixUjmjUof1dYO/2bkHNNRNNnslwCJRsOUDHT4VRtuwB14/1mqbb?=
 =?iso-8859-2?Q?fdk27Co3BWbQlAOKQE6odn++SxjA7DMNMPJqMlDh6tXpSvSgvZPrBXvEnQ?=
 =?iso-8859-2?Q?iSn56qhqB93y6VpLbyrSjQjOSsTM61nkRIuuUWrgp990efgKf/EcYlTFz8?=
 =?iso-8859-2?Q?aEHAwFKj02fKC+WkYDBRMwr8MVOKN8qcBeiOJb2bbpLETc3AKt8Ekx/na7?=
 =?iso-8859-2?Q?Ial+oRgqANLnuu+j6/o29k8pgqppPFnc7YquDkZoysmPrtNxNeTSjo/xkS?=
 =?iso-8859-2?Q?CFCF9bs/CM2bK+xqQddSUVb9MH/gq6wo5BRPvKUqry7ft+z3Xyp73hXiPV?=
 =?iso-8859-2?Q?UkWwIAdU77HxWyzqbQkWh8UooxKczW3ivh72kmTv8WYEmHxzwp6azShR3v?=
 =?iso-8859-2?Q?9lHKX73e7Sv8IK/iCg9MJUkcb4zSB98Rhg0KlTZff/tezhP9nVTYd9IgV+?=
 =?iso-8859-2?Q?NVvDem3SO5Dy1S3cKyvKyNVwum/wgIEH23BRY7GKH8bQ5oOhwUbvqdllMP?=
 =?iso-8859-2?Q?WRv2FAKKxv4a4ZQKZCpF02qKv2fiIH3pcmqdyO6/TjATdtNfnhT0I52pou?=
 =?iso-8859-2?Q?y7WhPIwD+q3iRCpRvYpF4Y+eO+UhCUFVpnsagT0v3pjBmBvbyAe0nsodxf?=
 =?iso-8859-2?Q?h662g9KsBu2JhgbTkJUauNXRHQJy/ikBWh3BUQoHbbIdGWurre3yttrQUA?=
 =?iso-8859-2?Q?EN5/jbMpiB7kLmHAsTiclzBo7ZtZdaHnmsUtg5yHVvGbzRBOpZJPeHk9WQ?=
 =?iso-8859-2?Q?Eyahl9d9jJR927OV0ZXvjpjPbCxq7BqKLlTjgp1f4Ikrru8CLDBKt5nfMo?=
 =?iso-8859-2?Q?wW3apKrY5alzZib9v8SxkW/2/pzaudP9+LTZlf1bovLkU5FxyzIrh2REBc?=
 =?iso-8859-2?Q?kj/aajCRTjGv+6oQGv4NZHwbK8lo9sOnfz+fVMILCCfw5rUN/HGX46ppXa?=
 =?iso-8859-2?Q?lndeOk0r95QIH6n1HaPXFZ0W/cgfNLXpy+LCgGxzgSLUivZM9X3rz+Xyn5?=
 =?iso-8859-2?Q?4ajdUoJgGCySMV4ZZKFbK/j4gR7Gd1UFCIKWXtT4Euw1nLtz9QCmXiYWBj?=
 =?iso-8859-2?Q?TpMfCKVnsFUNdRYNegGA++Btv1pIswuBv5Z07iuxsideQySjpKZVOx29Qt?=
 =?iso-8859-2?Q?tycbL4+7IgbHuD2dXIqvqUKjjPpsgDMrhjR439YDluS+CjPIVKqPruvjM5?=
 =?iso-8859-2?Q?yXLjaMTEpyVYA7tTQIcvIChwKp0MThtFgkd5/EwSg10CLqDseecjwzuCEU?=
 =?iso-8859-2?Q?CCnX7wqFplBWgc2jhGxuchtE7xioqukyIRaKBi8Le9F5x5yD21vSh0+R2V?=
 =?iso-8859-2?Q?h0CtIzncTJI7MIGXEj9wtgbu/1ofJUTygOnuw0gvu5QAcq7tx6kx0ijqbV?=
 =?iso-8859-2?Q?CU5+tAi0s8DbxeTMfXCSGtvAPxs72rd0qLz1GBLWADYq1mYVJyBGYcZAz6?=
 =?iso-8859-2?Q?TxcRQfKqvQu4Y4p4ncs5jXqrg5J5LvE5pLinIDCz4QiT9ZjDdHXARLXA4h?=
 =?iso-8859-2?Q?CcF7XNXgzK11r6+dbvFpNAJVNA2zEBs=3D?=
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: MuAF2RngDisB7pdyZnjq8nduc+3zre7ko+d5D/wmE8KEJAkr1TqV/+hzmAZhmAxJE/X9/DyACeXqCPxHo1bofmIizfpZIwCdzacchmjfvJYqdBi9doSLPd/yun6MW7s789juLvf+qea+Dbpxfidsva2YgQ/oKj+8wvFVnPqNM/qFcffGh+s15g6JOkreytoNV7m5wMCyqydKTiCscyzzhidsAossE+IV7u+6AaMrq+UmMj/gY7MKe/nHiVjiSnarUEltQ69WZA2idiCYITVocEGNfgTb8jMg6HOjyN1/mXYCWaO9Oor/TT/FMiXpvpl2B0yayF02EZgB3ffBQBIRKg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SA3PR11MB808482.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4ff56865-de48-4d3d-b7ec-08df64dc6246
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 12:16:21.3772 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: d4xiiYePuu6e3RTbpRR3XjJ3mLxi2pNDCNecrIjGw5mOLb1DgR9lNEXXxw/33Y581O6Z0StpvGYFM1w794se2/1/udiik1CrAPxkybbv0LwugEt+u7xrMooZcm7jXeu6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFEDAA4523C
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

LGTM,
Reviewed-by: Dominik Karol Pi=B1tkowski <dominik.karol.piatkowski@intel.com=
>

> -----Original Message-----
> From: Kempczynski, Zbigniew <zbigniew.kempczynski@intel.com>
> Sent: Monday, December 28, 2026 1:09 PM
> To: igt-dev@lists.freedesktop.org
> Cc: Kempczynski, Zbigniew <zbigniew.kempczynski@intel.com>; Kamil
> Konieczny <kamil.konieczny@linux.intel.com>; Piatkowski, Dominik Karol
> <dominik.karol.piatkowski@intel.com>
> Subject: [PATCH i-g-t] runner/executor: restore errno after system librar=
y
> function call
>=20
> System library functions may modify errno, so sequence errf() / return er=
rno
> may return not original error value but modified in the function call
> (vfprintf() in this case). ATM it may work but there's no such guarantee
> across different system libraries and their versions.
>=20
> Ensure errno is properly restored in executor logging function.
>=20
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Dominik Karol Piatkowski <dominik.karol.piatkowski@intel.com>
> Signed-off-by: Zbigniew Kempczy=F1ski <zbigniew.kempczynski@intel.com>
> ---
>  runner/executor.c | 1 +
>  1 file changed, 1 insertion(+)
>=20
> diff --git a/runner/executor.c b/runner/executor.c
> index 8103c2a523..fc02d615a7 100644
> --- a/runner/executor.c
> +++ b/runner/executor.c
> @@ -74,6 +74,7 @@ static void __logf__(FILE *stream, const char *fmt, ...=
)
>  	errno =3D saved_errno;
>  	vfprintf(stream, fmt, ap);
>  	va_end(ap);
> +	errno =3D saved_errno;
>  }
>  #define outf(fmt...) __logf__(stdout, fmt)
>  #define errf(fmt...) __logf__(stderr, fmt)
> --
> 2.43.0

