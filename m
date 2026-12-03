Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875AE606A322
	for <igt-dev@archiver.kernel.org>; Thu,  3 Dec 2026 06:33:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nsYvOXWu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39CCC10E105;
	Thu,  3 Dec 2026 06:33:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 313F110E105
 for <igt-dev@lists.freedesktop.org>; Thu,  3 Dec 2026 06:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796279538; x=1827815538;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=lfegtkFA759xKi5v6uiLf1RovSYmbITzpgY+GUatPgE=;
 b=nsYvOXWupUcc2/ZmFK73xa+UewMk8KMkNF6bOjlBe/2YeHWffK4e5Pdc
 WXt9MeF6PY5nxZuy/eT/mUTehEyZ6wjF3DGrBo3q9QBlI967MTe+T2Y2d
 pIDD2NAOVk2lvuZY9SLAVNYBv9A6MVY5QTAgl9gwONy93hfD0GJiI9GGl
 72dsYMeAVJi5Ob+TG0FHwwFdJEAbrK7+j490lkn0RD3sS6oGHjf906HLw
 D6QSjzdx/zD6uqIgt6ewa4KFRCSW6ZoIza0Yht2h1DjhZktFRqBS5LJ24
 VwGNirCAXHM0bdWelmljud52SPxx4wBPcaCXirvjYn1P5SzDVjF1qKGVN Q==;
X-CSE-ConnectionGUID: jzTuqcjcTEqtmtr+vwKOIA==
X-CSE-MsgGUID: +lDxHKIgSSGcET1VEHkqlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5133364"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5133364"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:31:58 -0800
X-CSE-ConnectionGUID: gWUc45lSRBq2+evHNh/JRA==
X-CSE-MsgGUID: TgNn8SDFT1iUKHYV9InHSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13933781"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:31:58 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:31:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:31:57 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.65) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:31:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IQmH136c2mdEC/aeW7n6ECWW3c9nwFwAm85UUVPr+lcFU4qemQTPipiAUUwIHmCTRc7jmGku9rUnJx+oBdbjLcTmQv/PEKXrWFczza0i6Fb3d/K3U/FCFKYdmb4MFWZyzxC5IJOOUvolsQq/Yz41W1+nuRpubJLDq5i1zrZsY2lmFkYJSTWfK+nJpZyj794P5Ikn1XTmoA/uQNlz92mqJxQ2x/kO0dKvqe+A3VsFkJ1IataMZ3/ewxZYJtzTJ8xVA6l95gO467TEiL6ir75ETY5fJp7PMTov5uNDK0lZT//y2V+hk2YAR4sO1q/L9Su1TFGRuivuOncmeDAW7uzNwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lfegtkFA759xKi5v6uiLf1RovSYmbITzpgY+GUatPgE=;
 b=j2e9/fM3om59lusWGNRANyGuYVMSbwz2F9wjGIz9xtTfMUpiFjn2H3yTb9pNqRqYddO/e8dvPjevS5Mex5L97HkajSefWx74+yKk+JoTgZ08dnGPlZ9EMZ3hwnyULAmVwBelLjWoeTQDsDXMblN454bvJ4whzLKF4diKJ/LcMByfbjwSTyRPU2ymxv21lwYo4z8OHvoxi7DVAOXwJw6BLPuGLIKrVsmZOOTopYm6NEJtnEa4LvdQBVjlktsF5y4wxSOLUoRxqrb3Iu1NaiqVCrxVPvGRFxZ//AvyU56RZ4+OFHpAGGSxEPethT07zlgTMAC5mnqJP0Xr7+Q2hKmn3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB8434.namprd11.prod.outlook.com (2603:10b6:610:176::19)
 by SN7PR11MB6994.namprd11.prod.outlook.com (2603:10b6:806:2ad::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 06:31:54 +0000
Received: from CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc]) by CH3PR11MB8434.namprd11.prod.outlook.com
 ([fe80::52c4:16e1:a67e:63bc%6]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 06:31:53 +0000
From: "Dandamudi, Priyanka" <priyanka.dandamudi@intel.com>
To: "Thomas, Sobin" <sobin.thomas@intel.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>, "Sharma, Nishit" <nishit.sharma@intel.com>
CC: "Brost, Matthew" <matthew.brost@intel.com>, "Konieczny, Kamil"
 <kamil.konieczny@intel.com>
Subject: RE: [PATCH i-g-t v9 1/6] lib/xe: Add __xe_vm_bind_array() returning
 errno
Thread-Topic: [PATCH i-g-t v9 1/6] lib/xe: Add __xe_vm_bind_array() returning
 errno
Thread-Index: AQHdghQvKztwCWsKm0yZ1KrBw7lDA7dK26zw
Date: Thu, 3 Dec 2026 06:31:53 +0000
Message-ID: <CH3PR11MB843439D76755054DCE17E4988D4B2@CH3PR11MB8434.namprd11.prod.outlook.com>
References: <20261202041809.713401-1-sobin.thomas@intel.com>
 <20261202041809.713401-2-sobin.thomas@intel.com>
In-Reply-To: <20261202041809.713401-2-sobin.thomas@intel.com>
Accept-Language: en-US, en-IN
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB8434:EE_|SN7PR11MB6994:EE_
x-ms-office365-filtering-correlation-id: 9dee2e85-bf14-450b-9888-08df51071eaf
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|38070700021|10067099003|56012099006|261021123027099003|261021121427099003|261102123227099003|18002099003|22082099003|11063799006|4143699003;
x-microsoft-antispam-message-info: UmHoYsuVJ3/Uhq2GyZaNsGsrjwk1QY8JhzViM5cgaSoQ1tGXz54f6w8Fc2DsHR3ZyWu9itudfLXMhVW0mXjP8rJ6iJ6gI1V1PJN3Id8M0kxgvZ/a8Rzx3yYlES3tl34Cjh3BWQbch3oh4J+lC7mvlz5+qO9ILT36B6DeelaHAbKTWuEKadNnBnPK3TYv7KrdXwB/e2dRGh9nuRhQwinWwLb8Z990FElAU6qj2CObJihUVw7SFkyc8gzrKJjGgkvNEgdOhihyS3U0dIZX9ZHHc1lLwX5+M7LzYKOHhYXDmrPVR5/tbId3LfY4pNblTwy0CIJ264C12f2czdgq+DP6YCCtZ6XOA0aUZOkdzP/B+kzvLsiVFiOWNtCvtE1nLSAOOPiCxWDFA1SFSL0pePrOt6ckfoT+m1Q3NNR7ny1zMJs0TqSiIb+oWS6o7o357btZUw9+RLxbRDoCZxBOeTwDbKYQ8w9VPHznrizUjvLd2X9kfcjBcw5WjJuevEyqylolHSjPoUWsbCsqci8zSqx4LHS1mv6A7ELDBCfWrllRwtnQWPG31kCgX+OObEwgdVGoU5//NHsXIBPdKbkdRieDLCesM0oMjtjXaHqJoRDxn2ggU+EWfykOHavWoipkOJkqctUJA1LzJhG81ox52rxQzzMJC/WREAnY/EP12Iss6umYM07ggUAFNCmwe121NAu4AOI6/kEMSBMquMeUWf3Uf0ytEaPzYKMrMEoi0EB44G4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB8434.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(38070700021)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?skegXw6oG45LZdLdTiOXS6K82ysTlEbX4qv91xhnMFCNu59kT0Y3Vf3jlZ5K?=
 =?us-ascii?Q?RPTPL1fuI9eHq+1ZVTQMpcq8VuRv/TwRx0/SeF63V4mlVEVI0rrpijeqjMBi?=
 =?us-ascii?Q?Da2RPAcIKg0SeifyIcRdpKb9yjEV53/SS0hxoETD9G5KaHVs0dy8GZKo5Q3x?=
 =?us-ascii?Q?Grqk9HG9S6HrnVUm5ZAIK4uzdpSosNGt9CFsohGkPbMReEOmfaKXmnQ1toen?=
 =?us-ascii?Q?9zW8MM91LKVgxRA5BARJBD533oy8+YKggoy6DhVTHSeFuI/Xr4ZNFcHJhjW3?=
 =?us-ascii?Q?Khs/7smTrni/y2TolaJpLMUyeAlmY5uAmKET4/sEQz0er5pp6q83eZLHAu3E?=
 =?us-ascii?Q?vyfA5QzCVRfOxXTY4bBuAxxbQYrKovjj464d04WucTtU5NaLlaTlZ4DcukXF?=
 =?us-ascii?Q?Jc2EwL6ffHyc0DVbw7C7jQkY/8hQeoOCZkkQFNwLPd3D/4/ELO6IyUpWRzhP?=
 =?us-ascii?Q?wcWVTINN0mcZbY11iRArC3caZ8VLL2blJdW9r0WyRFPGofGsejBCsFHTI809?=
 =?us-ascii?Q?NZh/Fg8Alj9zJx9bdh4tXj/JKMVl9Lv0y+/shf7CC7WHcDKPPLXk61yD1/WJ?=
 =?us-ascii?Q?+PhNu5gFUoZ9qSpmWS7gzfA464GC6TlTl1tzv4V8GGl261LNjqn1GxTZMA1e?=
 =?us-ascii?Q?9rE4SSOkJ3glrymcPDQhKDXh6szRQDjlrUSJWKHFSMN/l97k/Vttg9sKjKne?=
 =?us-ascii?Q?oE6gV0bGlX2E2ghReVhwwVEEM0PNYEHVN8LDMr+0+OXgV5IehzfEdvD/9CqS?=
 =?us-ascii?Q?y8TVL6KaUvVg30gqAmmkK4Wb0M1SPm22O93rEaX+MuULGFJ/qZMQMNm50WFk?=
 =?us-ascii?Q?yq3V0i9aBskoaubBZ5tTPW/NsgP97SYdXYAGt7bIkbs7QBJ5HhRON/8VRNzD?=
 =?us-ascii?Q?goL7APaTQ39N8bUpHQ1eClKq6AG+XOTs4uH/Vw8kXse2oVdTJVF568o6egTy?=
 =?us-ascii?Q?15Jwi5DkSwN8uHLlPgQDmyvZ2QARnxSEtO3IeM4zDS61ZzwuOKHxMUkX3CbP?=
 =?us-ascii?Q?+L9sga+Se4WPnn7apa2B4aVz7O0wfuXQlATgd09kipyAUZPZ896RDIMV+5XZ?=
 =?us-ascii?Q?QtiJlSQfU1PYjmcmR4vCrFYuX4FDkKMGJym9Zj7yC+r4rzqh5i+eJJb4CJ+R?=
 =?us-ascii?Q?VmBVYeYJNb1Cw35zmLPNGpbNBiV5howqWgHMvWN/Ecr7WOR+zmN3DmYb+Ie5?=
 =?us-ascii?Q?81UHSfv009WeIHSCEijEX2ue9EVznjCUcH5IOYGF6YAfoBZTT52OwDaJ62rQ?=
 =?us-ascii?Q?pD65AtZDLL1/Cqoe0bLH5Fy7xWhdrIp0c81Aqx6nhTpezTEEqnhyXzhsYRpd?=
 =?us-ascii?Q?Z+nn34hWM0OQ7hTWFPesCTsWPy3svC0v7mcn5aZm73gSUuNk7RgsgFzBOuSW?=
 =?us-ascii?Q?9Dwv2t3kscUQU9E/THICkxpFFIGENDtkoxGK0PiGHQcFJylfc6M+7mTSD2Vl?=
 =?us-ascii?Q?v8bjY/2xZn1TYZkt6DebBaDs3sDq8d3Pfr9vBpWNb8ilRnzJAjl54Dchn9TP?=
 =?us-ascii?Q?EYvY23WnsdMX3hlYiNSGT/AKVHPIMzgFLNMfYx9RswSI+r21HFDWiQixzxrh?=
 =?us-ascii?Q?jGJLosjv30SR5vV7PvaYBMUOAtlbMPsw2OrdQiY6YcWn8g42tYbMER4Zr2bm?=
 =?us-ascii?Q?SbzMBzS8SLMMUF8++0ALQE0c8/4221YmvYPgql6ep5PIkjee4ddHuWdIk8bf?=
 =?us-ascii?Q?+4otLZXgfDJq06w/k+MojGiJmB+NCzZVZrMeszer4ypbabAj3zq63RPoEHf2?=
 =?us-ascii?Q?SSSGH8oonQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SHBn8Z3RY+vVdC3oDT3UIcLTx/QDzMhQtZ06CJaYylZ+/1/KyvkFmlJSUefqFvF5/DPUaJCM2nLALbzqI3Z3aTMoC+5LH4OlQJlqN8JbbHir9XH3/XnRwJP63dKpc1AcjEC9tu3/r5K1Z4iXkVOYd+5Ce3MnYdz77aqyVvWZr51bbA8I9YaCkl+Q3T2QChITz/HAlfWecV7GvfID2KWmjBFYsCI2zA+yyZbmZXiJsMO/xaeseiL1sE4UYHTLHBbkN0lZawNjwOkym/QFDR6Vg82kkW36AAky0eAxAZv8tIZIUrYIAQNcaaOUL+fb+YIHStrZNUgt+Puf37LqPgH9bw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8434.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dee2e85-bf14-450b-9888-08df51071eaf
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:31:53.0992 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Lgv3JqnoZWdSAQXtdpRA3FWzjQUaYA7pIsiUwrSosdbOE6bmO8U8uCsiuORqt06fXMB5M2OvUNiMqyOyYySx0c94JDuoud6BU6TOuJ6NJzc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6994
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Thomas, Sobin <sobin.thomas@intel.com>
> Sent: 02 December 2026 09:48
> To: igt-dev@lists.freedesktop.org; Sharma, Nishit <nishit.sharma@intel.co=
m>;
> Dandamudi, Priyanka <priyanka.dandamudi@intel.com>
> Cc: Brost, Matthew <matthew.brost@intel.com>; Konieczny, Kamil
> <kamil.konieczny@intel.com>
> Subject: [PATCH i-g-t v9 1/6] lib/xe: Add __xe_vm_bind_array() returning =
errno
>=20
> xe_vm_bind_array() asserts that the VM_BIND ioctl succeeds. Add
> __xe_vm_bind_array() to return 0 or -errno, and keep xe_vm_bind_array() a=
s an
> asserting wrapper for existing callers.
>=20
> Signed-off-by: Sobin Thomas <sobin.thomas@intel.com>
> ---
>  lib/xe/xe_ioctl.c | 22 +++++++++++++++++-----  lib/xe/xe_ioctl.h |  4 ++=
++
>  2 files changed, 21 insertions(+), 5 deletions(-)
>=20
> diff --git a/lib/xe/xe_ioctl.c b/lib/xe/xe_ioctl.c index c8ed99182..6d98b=
01c7
> 100644
> --- a/lib/xe/xe_ioctl.c
> +++ b/lib/xe/xe_ioctl.c
> @@ -178,10 +178,10 @@ void xe_vm_unbind_all_async(int fd, uint32_t vm,
> uint32_t exec_queue,
>  			    sync, num_syncs, 0, 0);
>  }
>=20
> -void xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
> -		      struct drm_xe_vm_bind_op *bind_ops,
> -		      uint32_t num_bind, struct drm_xe_sync *sync,
> -		      uint32_t num_syncs)
> +int __xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
> +		       struct drm_xe_vm_bind_op *bind_ops,
> +		       uint32_t num_bind, struct drm_xe_sync *sync,
> +		       uint32_t num_syncs)
>  {
>  	struct drm_xe_vm_bind bind =3D {
>  		.vm_id =3D vm,
> @@ -193,7 +193,19 @@ void xe_vm_bind_array(int fd, uint32_t vm, uint32_t
> exec_queue,
>  	};
>=20
>  	igt_assert(num_bind > 1);
> -	igt_assert_eq(igt_ioctl(fd, DRM_IOCTL_XE_VM_BIND, &bind), 0);
> +	if (igt_ioctl(fd, DRM_IOCTL_XE_VM_BIND, &bind))
> +		return -errno;
> +
> +	return 0;
> +}
> +
> +void xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
> +		      struct drm_xe_vm_bind_op *bind_ops,
> +		      uint32_t num_bind, struct drm_xe_sync *sync,
> +		      uint32_t num_syncs)
> +{
> +	igt_assert_eq(__xe_vm_bind_array(fd, vm, exec_queue, bind_ops,
> num_bind, sync, num_syncs),
> +		      0);
>  }
>=20
>  int  ___xe_vm_bind(int fd, uint32_t vm, uint32_t exec_queue, uint32_t bo=
, diff --
> git a/lib/xe/xe_ioctl.h b/lib/xe/xe_ioctl.h index bf40fb6bd..517733f24 10=
0644
> --- a/lib/xe/xe_ioctl.h
> +++ b/lib/xe/xe_ioctl.h
> @@ -126,4 +126,8 @@ int __xe_vm_bind_lr_sync(int fd, uint32_t vm, uint32_=
t
> bo, uint64_t offset,
>  			 uint64_t addr, uint64_t size, uint32_t flags);  void
> xe_vm_unbind_lr_sync(int fd, uint32_t vm, uint64_t offset,
>  			  uint64_t addr, uint64_t size);
> +int __xe_vm_bind_array(int fd, uint32_t vm, uint32_t exec_queue,
> +		       struct drm_xe_vm_bind_op *bind_ops,
> +		       uint32_t num_bind, struct drm_xe_sync *sync,
> +		       uint32_t num_syncs);
>  #endif /* XE_IOCTL_H */
LGTM,
Reviewed-by: Priyanka Dandamudi <priyanka.dandamudi@intel.com>
> --
> 2.55.0

