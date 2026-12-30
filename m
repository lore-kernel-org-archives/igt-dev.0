Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F327606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 03:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aPqQmqf+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42C4C10E22B;
	Wed, 30 Dec 2026 03:11:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 080F710E00A
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 03:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798600212; x=1830136212;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XyOIb5jQFcmuzbZU1gcZjGam+RsQRsBBnjvmiAC8zWY=;
 b=aPqQmqf+vxfQzUgZ/g/7UohHTjIzN2MN56DN8F1HvAkUMjTNuEjNLTGC
 yExIYbIEF1OwrTmrmHtXFaCAj73+zwsjwGiT9sfXGznY3NhgnUMDxm5j5
 brqMIlz9FJRQMlS2XOF2iSTEMz6OwxpggJZJMOk6+b1CdauUumrgG9kcy
 H9yRWVZ2yQYXtEHgXoXdbaGKoQPCU0cILlQ7PTKl8ImkgfVTgbV5HoQRl
 xTpVVuM7Y2UXoJQuSObwnd7YL/hIZWQ2rloQgwvngzy4tZo7HcBWnMBUR
 c0J+q/vlBrdSyeWGIBpMu5Qp4UcThxNKL3baWW40VQ66p9r3baz1j81ww A==;
X-CSE-ConnectionGUID: fKazuZUnSW24N505AD88Tg==
X-CSE-MsgGUID: JwpDpNQOSeqEVxuOoCIYRg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7495611"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7495611"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 19:10:11 -0800
X-CSE-ConnectionGUID: ldaElRxRQ2aJLbmIXKKFOg==
X-CSE-MsgGUID: C7S1fyqITMGwSNTxfmDiwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="20897088"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 19:10:11 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 19:10:09 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 19:10:09 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.49) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 19:10:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mSvG5N5FlZZhgVevaSgzzqnEsy8lqF6WIK3oXdyjPvlF29yggQS47aRY248d+twrkLzAKoHMFog2jpGsd8hQFhv/bAZ3EYaIqM+anKjtoViCjdCrg1Nlp4gdNU9LFqkNNhG+V3aSiEtp4V35KM4H+eqk5ZkYUttI9pROiM1tMdFfAO6v4NwdeAdmz9H2GRWqy6CC2So/tAmoxwucECkpkyLdtRtFfq2QyumoEdWTvWJqO72qlLJGuRHKMGOJLPxild1IaLvO9KeoBaE2WivTlzVeu0000fSXqAvPqwW468mU/V5WzzlpVFkj7TNFRGiAt4dvi8glo4YqFf9YdIGOLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XyOIb5jQFcmuzbZU1gcZjGam+RsQRsBBnjvmiAC8zWY=;
 b=dayg4EhyzQOCh07opYXvr+BYecOTulNjo4hZ3+OEugkYEdZVrPhxdMh44wg/EPmppLWa7yUXOSlbiP9ZDRmh8PzDEuBEMbHjBpJe/MRlT14undkPplYLDrbDT4xamseFvoJtVMo+RbjS1F8AtzekF/gC9zV3W40L+okkw3aQ33uBy+3Uxou+VcMOV/4dg31VGxGzmZ8qr8IEXWaQkCadh3Z9ZMT3m58myiBaqGuOM5cXaMy94hfYcXXIHIu7Y6y1wJCJV5m2fw2GMvlC4i289OrMB65mMtwEP2Hfs9k5A02CrRhFSR21FXo69Fy8eMuAZj56kPts4TR7g77/dEJVbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from IA1PR11MB8175.namprd11.prod.outlook.com (2603:10b6:208:44f::12)
 by LV4PPF8ADF55A96.namprd11.prod.outlook.com
 (2603:10b6:40f:fc02::228) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Wed, 30 Dec
 2026 03:10:06 +0000
Received: from IA1PR11MB8175.namprd11.prod.outlook.com
 ([fe80::54ac:6bdb:ce41:3768]) by IA1PR11MB8175.namprd11.prod.outlook.com
 ([fe80::54ac:6bdb:ce41:3768%4]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 03:10:06 +0000
From: "S R, Avandhica" <avandhica.s.r@intel.com>
To: Kamil Konieczny <kamil.konieczny@linux.intel.com>
CC: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>
Subject: RE: [PATCH i-g-t v1] tests/intel/kms_fbcon_fbt: Fix Do not drop DRM
 master in restore_fbcon()
Thread-Topic: [PATCH i-g-t v1] tests/intel/kms_fbcon_fbt: Fix Do not drop DRM
 master in restore_fbcon()
Thread-Index: AQHdgtS3ZWpg9GLveEm4WQo2gu+p9rdLSZMAgCnEcDA=
Date: Wed, 30 Dec 2026 03:10:06 +0000
Message-ID: <IA1PR11MB81752E6F9FB2C1573181873BB120A@IA1PR11MB8175.namprd11.prod.outlook.com>
References: <20261203031519.998942-1-avandhica.s.r@intel.com>
 <ob22rdipiuxgv7udfje26zbssgiejzxnofomolz2u7fhal6gcl@cvfmkw6rg52i>
In-Reply-To: <ob22rdipiuxgv7udfje26zbssgiejzxnofomolz2u7fhal6gcl@cvfmkw6rg52i>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR11MB8175:EE_|LV4PPF8ADF55A96:EE_
x-ms-office365-filtering-correlation-id: bacabb9c-a1a2-42e5-1f6d-08df662267bc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|261223233116899003|376014|1800799024|11063799006|56012099006|4143699003|38070700021|18002099003|22082099003|261021123027099003|261009223027099003|261022113327099003|261022105027099003|261026140227099003|261022075727099003|261026121527099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: fg/WTaSEujZqzhp3SWlbt4mgzR4W7F7qEnA4AU3WR11TZxJN6N/Q6/DmynpFosDRQssU6Fpnwt/49FKrPZ54hG9sSUxw7sbZKVgbT8SNKLDUjTwwMyi4vDoJAJk+oi3bdz/8DZSd1WQI27VxSci6fRUPAhtpV/KbbfIOW7h/pHQ9slOlUsC/PVcba3ExvxBcpxOSsTt6QuZFVlCU9REpb4vBugcnNXH0U9aHBKJN5RSI+BIwY3TWkUnp+E/hqzI/1CV4PvqY/o4K2O+wSCn8vESTwUJjFXOMyu6Exqj3EscVTCTjpeKK3ZQV2utQ4++IdDcOvH9j1QtSI2WBtXgx8OpHBnksEZEFZIO8Iu+XeKqB5nLNrKNRrHQ3C1+alb5v84w/KyTZxsVDKchiqfhmc3KZWOKh8XB9Y3vdalJUpRvp1G99we3KvFHZ6yzJ4o5PLfE6CLvohYR7d35ftC/+QGOA6/QVrkwAM693juwaRq2gh+9SicWZIeZc+j6oajSsdOy041+0XsjV2xsf7bDBbSK+1f/qoPTpaCEDb2YrX9vkZiY4TUYqonrs5EzZUb/kUCe1BK8U39kpiLf/V1aJdSc+cwW2SyeKDfv/f2JOXIjPcMKDdl+nnOlXym6PtXoWPTPhTRl0qcGDYygNncKeYWChnT0/+xje4j5bJhRB0rAvBf4HJiBoW31QKvmFKbnWN5WE/j34owNjnWkQTgWmV+jumN2CcNhPn6so01G7cqQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB8175.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(261223233116899003)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(38070700021)(18002099003)(22082099003)(261021123027099003)(261009223027099003)(261022113327099003)(261022105027099003)(261026140227099003)(261022075727099003)(261026121527099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M3FaZURqYkN2VjFPazgzaG9yRkdSNWFZeGdDM1lHRk1lekxobWZRUjl2SWJM?=
 =?utf-8?B?NmREd1NPQXpIc1FSR01yRjU2Q3dabjhHaE9PYWNueFZDZFp1bTY3amNTR094?=
 =?utf-8?B?QVo1dThaRXBrd2diVUVGYXNRT0kwYlJZV2sxMERiNXNZSTc1WFVqNVl4b05v?=
 =?utf-8?B?WE5UQU5zSzZmdDNqRERTZWk5bDFianI2N1JiTURmeHJMRXVTdEJ1MmpSclFI?=
 =?utf-8?B?czRReUFWUVlUcENrTHFjN1Fnc3hwcVNRN2VYOFdwcWRnZEJyaDhhMEJYOXV2?=
 =?utf-8?B?U0pUQ1JlL3BxKzl2anhoTVc1aE9mZzVUQWRwWTJTenNOZjFPWDdJc3MvRkZh?=
 =?utf-8?B?d21yYjZJdFZIYUJhWXFIOCtZOUFOSmRNNTNYYnltN25RWkNreHg5SUlCdnBL?=
 =?utf-8?B?SWdrQXlOOVV3SnN3WmpBWFN3d2VaRGwvVkVLRlB6MUl2NEkzZmZOVkNnSkpW?=
 =?utf-8?B?ejJOQUQ0c1k1SkcwMVREc1phZ3pBeE5hWjY3MjdjZkh1YW1aNzgzOVhMSHk0?=
 =?utf-8?B?UFpqWjlnd291QTgyeTNIMkk2M2I1anhqdkIrVmFYTzdLYUhGM3hoMnJsYlBN?=
 =?utf-8?B?RVM2V0dGMGROM2l6TFZwQ3g2WHRBV25nbUR1b3ptV0huMDRzOFhvNUh6N21a?=
 =?utf-8?B?eEM5VzVXaCt2cGRpWEVQNWQwK00yeG1PY2l4TFNraVp4SklGQXRpbUFOOGdE?=
 =?utf-8?B?dHluajN4Zkl6UWw1ckladG5LY1pOQkZNbXpFVWpxTE5YMDRiV1VPMzRibW5t?=
 =?utf-8?B?MzV4WGExMWsvUnp0dGZpdUFKS0pKMzZHZG9RUnhPVzQ5QXAxUlNyd0o5RnFw?=
 =?utf-8?B?ZStiby8zWTRKWjBtelBMN1c2STJQVnlzNlVRZkh1aXYxNTlESVduUTdkeVk1?=
 =?utf-8?B?ZXZTZlZRVjJVSytBM3Z2NVhrcVFibUkrd090YjgvVk1LcGZZMFFyc3U0eVpX?=
 =?utf-8?B?aDhQU3VLOFMxVzdmZUs3RkVlcUMxVmR3SGFaa05kMkdzbXBoUkl0RFFRRm1O?=
 =?utf-8?B?UHFmMmtQZDEzcktFUkNXaVdURWtxcHR2ak8zeGhjYThxcGpVN20rc2ZYaFdZ?=
 =?utf-8?B?MVJncGsvR3EzVjlFTVQrTU1sSXVvTkdGQmdHdjd5eUcyamNPRDN3TEdkVDgz?=
 =?utf-8?B?cUdUZE1BVTlBdG4vQ2czNWlJaEpFTXRueFVuRWl5SEdjN1ZPQUQwcEwyVE1t?=
 =?utf-8?B?T3FIT3hrTTBFT1cybXhXWDFJN2lTTHJka2tzZXVwVFFNNFQxL3dJMVhmZTg0?=
 =?utf-8?B?SUNzcmhUWVlpS3QvU2xjWjBiVFIwT3BCSHU5UE9CZGJEeWdIaVhCdUZaU29X?=
 =?utf-8?B?dHp2d0ZXdkJJWUxKcVJvdTJtT1ljS2JlRnp0OEFhUmtMb0szcnViRHlwTlRO?=
 =?utf-8?B?RGdBcDBIa2l3WnF3UEZ2Qi9wUmhKMDhqa1lIeU9waG9IdTBoM1o0V0ZBbFg5?=
 =?utf-8?B?NWpTY1psNy9MOEJqaWdqRE12OUpqSERTdm4zMFBWMnNtWTUvcGpIK2VDQWh0?=
 =?utf-8?B?bkFCTzR0VXpPcStzb1ZTVkZBRXNZaHE4aFhsVVNVLzJHOTlxblczOXdTY2Z6?=
 =?utf-8?B?R0JnVEw5NUlqWXQvRlQva1VUeGU5R1JId2RLdG5PT2RWM0hyM0FDTGlLajJj?=
 =?utf-8?B?Sml6T2c5NEVKM0tzaXFGTExvZHc4cmhnMDBSSlZtRnN1Q0xuNVRnUldIWHh3?=
 =?utf-8?B?OU5pMnBuMmNMMzREa1h1YjNjSW9Edk1KZWxpNWlmV2FhbVh4QUlqb1Y1L0JX?=
 =?utf-8?B?cTJ1Tm5IOEV6ZHJoZ3JuNEhtUUNwVUJsdHFYRXo1d2NGVXZmZ2ZpM1hpR25m?=
 =?utf-8?B?R0ZyOXFWWEkvaERveEwyRk5NWGdFK3ZHRHMyRlRaakJQNEJDMU9sbmREL0Jt?=
 =?utf-8?B?czhiN2EyYlowblppZDhSU1UzMXJyamkrb2gzSXc2QkhmaVFzb3A5NGIvc3dM?=
 =?utf-8?B?YzVjSkhsWXZZVjN1UWRVbVZRYUROSVJsK2FVTnp4SUtyeEJaTzZocVVhWHVW?=
 =?utf-8?B?MGJwUmZCQ25XdjJib3ZTcGpDbTVFQVNxd0lCd0ZsYjVkd0JuVFdRaCszZzBm?=
 =?utf-8?B?RFBkQUFBdmlKSTVWQ1E1WDhzRW9BZ3MyQVNiNnFoT01telFpSk5nMVl6RDFN?=
 =?utf-8?B?ZUUxSEZFYXRNUHhjbHJhMXM5Y2tqQlhCZGZnR3RwQ1dGRjgzV2IrRGhEVGZP?=
 =?utf-8?B?RVFSUEVBZEwwRWZGWW9jMGl4NFUrK3M3NHVPbmhkSnFqekI4QmFaVDlRV0lQ?=
 =?utf-8?B?U0dNVTNzcVVLQ3NRMWJIdG5SbmFObDY2L1R5SksydFB0bE9Fc0ErZ3RyTmpy?=
 =?utf-8?B?bk1QTDNhOWlOcUp4cXlCQnZzemp3QjRiN0J3QTBuTTR4SVRtVm5IZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: UAMfG8U7Bufm2EgmgGnC/WG5Qsk+F9ZoMhKKeGHdInvE+/pyqQOIhD8CyfsvAh1vxWt+f3dby2B6BtrbQf5b1WL3Yk2HW4yOKkVkH6ZoIAnATrNixM9TCYGPAhBPQYQcE5FjVTmCEEL0uYNggIgm4Yeej9aIjHohoVy+Njke9jzpY2MaN3UhxA3MtfAkGcHZHQTlTs+x1roM42xSw7T1N79ZJFvYltWnUVN1Pgzoj08HTgAICQ2SMttC6SvGICCVMRAeLMltKkZRomj/0TAZz8lKzWwnUqjAKYdQ224R3gi9NxBw9uWuZEEmf2ElaFFqjr6g2+C8V4dkr3SjPs0KJA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB8175.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bacabb9c-a1a2-42e5-1f6d-08df662267bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 03:10:06.4575 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: IQ3sAWTPXpbgxrtnl6eb1iRiDJk++Lf+yzdpG6m0dtEHjFbZFwJSZCGSVJ58rl9Vk8sdzF8yq+k+96Z+DFSkfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV4PPF8ADF55A96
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

SGkga2FtaWwsDQpUaGFua3MgZm9yIHVyIHJldmlldy4gDQoNCi0tLS0tT3JpZ2luYWwgTWVzc2Fn
ZS0tLS0tDQpGcm9tOiBLYW1pbCBLb25pZWN6bnkgPGthbWlsLmtvbmllY3pueUBsaW51eC5pbnRl
bC5jb20+IA0KU2VudDogMDMgRGVjZW1iZXIgMjAyNiAxODo0MA0KVG86IFMgUiwgQXZhbmRoaWNh
IDxhdmFuZGhpY2Eucy5yQGludGVsLmNvbT4NCkNjOiBpZ3QtZGV2QGxpc3RzLmZyZWVkZXNrdG9w
Lm9yZzsgUywgU293bWl5YSA8c293bWl5YS5zQGludGVsLmNvbT4NClN1YmplY3Q6IFJlOiBbUEFU
Q0ggaS1nLXQgdjFdIHRlc3RzL2ludGVsL2ttc19mYmNvbl9mYnQ6IEZpeCBEbyBub3QgZHJvcCBE
Uk0gbWFzdGVyIGluIHJlc3RvcmVfZmJjb24oKQ0KDQpIaSBBdmFuZGhpY2EsDQpPbiAyMDI2LTEy
LTAzIGF0IDA4OjQ1OjE5ICswNTMwLCBBdmFuZGhpY2EgUyBSIHdyb3RlOg0KDQpwbGVhc2Ugc2lt
cGxpZnkgc3ViamVjdCBhcyAnRml4IERvIG5vdCcgc2VlbXMgcmVkdW5kYW50LCBmb3IgZXhhbXBs
ZSBiZXR0ZXI6DQoNCltQQVRDSCBpLWctdCB2MV0gdGVzdHMvaW50ZWwva21zX2ZiY29uX2ZidDog
Rml4IGZ1bmN0aW9uIHJlc3RvcmVfZmJjb24oKQ0KDQpvcg0KDQpbUEFUQ0ggaS1nLXQgdjFdIHRl
c3RzL2ludGVsL2ttc19mYmNvbl9mYnQ6IERvIG5vdCBkcm9wIERSTSBtYXN0ZXIgaW4gcmVzdG9y
ZV9mYmNvbigpDQoNCnN1cmUgd2lsbCBnaXZlIGEgcHJvcGVyIHN1YmplY3QuDQo+IGlndF9kZXZp
Y2VfZHJvcF9tYXN0ZXIoZHJtLT5mZCk7IGF0IHJlc3RvcmVfZmJjb24gZHJvcHMNCg0KRG8gbm90
IGNpdGUgc29tZXRoaW5nIHRoYXQgYWxyZWFkeSBpcyBpbiBwYXRjaCwgcmF0aGVyIGRlc2NyaWJl
IHdoeSBpdCBpcyBuZWVkZWQuIEV4YW1wbGU6DQoNCldoZW4gcmVzdG9yZV9mYmNvbigpIGRyb3Bz
IG1hc3RlciB0aGVuIG5leHQgc3VidGVzdHMgc3RhcnQgZmFpbGluZy4NCklmIHllcywgbWF5YmUg
YmV0dGVyIHRvIGFkZCBzb21lIGluaXQgZnVuY3Rpb24gaW4gYWZmZWN0ZWQgc3VidGVzdHMgYW5k
IGV4cGxpY2l0bHkgc2V0IG1hc3Rlcj8NCg0KTXkgZ3Vlc3MgaXQgaXMgb25seSB2aXNpYmxlIHdo
ZW4gc29tZW9uZSBydW5zDQoNCnN1ZG8gYnVpbGQvdGVzdHMvaW50ZWwva21zX2ZiY29uX2ZidA0K
DQpzbyBpdHMgaW1wYWN0IGlzIGxpbWl0ZWQ/DQoNCnllcyB5b3UgYXJlIHJpZ2h0IGFuZCBpdHMg
aW1wYWN0IGlzIGxpbWl0ZWQsIGl0IGZhaWxzIG9ubHkgaWYgd2UgcnVuIHRoZSBmdWxsIHRlc3Qu
DQoNClJlZ2FyZHMsDQpLYW1pbA0KDQo+IHRoZSBtYXN0ZXIgYW5kIGZvciB0aGUgbmV4dCBzdWJ0
ZXN0IGl0IGVudGVycyB3aXRob3V0IG1hc3RlciBmZCBhbmQgDQo+IHRyaWVzIHRvIHVuc2V0IGFs
bCBjcnRjcyB0aGF0IG1ha2VzIHRlc3QgYXNzZXJ0aW9uIHRvIGZhaWwuDQo+IA0KPiBTaWduZWQt
b2ZmLWJ5OiBBdmFuZGhpY2EgUyBSIDxhdmFuZGhpY2Eucy5yQGludGVsLmNvbT4NCj4gLS0tDQo+
ICB0ZXN0cy9pbnRlbC9rbXNfZmJjb25fZmJ0LmMgfCAxIC0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAx
IGRlbGV0aW9uKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGVzdHMvaW50ZWwva21zX2ZiY29uX2Zi
dC5jIGIvdGVzdHMvaW50ZWwva21zX2ZiY29uX2ZidC5jIA0KPiBpbmRleCAzNzhkMGVhOGEuLjE3
YzdhOTg5ZiAxMDA2NDQNCj4gLS0tIGEvdGVzdHMvaW50ZWwva21zX2ZiY29uX2ZidC5jDQo+ICsr
KyBiL3Rlc3RzL2ludGVsL2ttc19mYmNvbl9mYnQuYw0KPiBAQCAtMzQzLDcgKzM0Myw2IEBAIHN0
YXRpYyB2b2lkIHJlc3RvcmVfZmJjb24oc3RydWN0IGRybV9pbmZvICpkcm0pICB7DQo+ICAJa21z
dGVzdF91bnNldF9hbGxfY3J0Y3MoZHJtLT5mZCwgZHJtLT5yZXMpOw0KPiAgCWlndF9yZW1vdmVf
ZmIoZHJtLT5mZCwgJmRybS0+ZmIpOw0KPiAtCWlndF9kZXZpY2VfZHJvcF9tYXN0ZXIoZHJtLT5m
ZCk7DQo+ICAJa21zdGVzdF9zZXRfdnRfdGV4dF9tb2RlKCk7DQo+ICB9DQo+ICANCj4gLS0NCj4g
Mi41My4wDQo+IA0K
