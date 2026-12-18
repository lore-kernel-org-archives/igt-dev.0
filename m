Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9885606A32D
	for <igt-dev@archiver.kernel.org>; Fri, 18 Dec 2026 08:31:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d4HE0DXF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73757112002;
	Fri, 18 Dec 2026 08:31:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2502112002
 for <igt-dev@lists.freedesktop.org>; Fri, 18 Dec 2026 08:29:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797582600; x=1829118600;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-id:content-transfer-encoding:mime-version;
 bh=n02rif/CsqGpULQ2t7CsWuOPRiZSzhxp6NhFcd2P2Ao=;
 b=d4HE0DXFYMuyG8ZimVLLy0gY+H+Lozy/RGWSKazsg/76i2SoWwcbU6S7
 JPjjhwYvJ7pPQj3LkQWZeAvBjKa7sNBS/kL+bATya21oGtr7Psl52mIcQ
 BQ4ehAeB0ksxVMCvLrNKHOksoWJp8MNpAeSoV+eU94lXB2FCEgyhjsMfZ
 XlweYBUrsMzZPHtnpWmmPG5wWt7TuyOxejAn/ZBGj1D+K4e5Jt1AGa1P+
 nV9iA4IZ1SDqS7FtPLoCcnLcN6HO+kZKutDE6SgyHwlwOlMey8CuU7vpv
 HRcFijWKvhMc8PNNzkvbK3ZRWhQpfZu7dFGZQiSk/2vFJuSX+0loW0/1a w==;
X-CSE-ConnectionGUID: ofDn4cnFSH2qGJRFk2GjLw==
X-CSE-MsgGUID: JCfoHLmuTqGz0ZvdvNIhxA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6602671"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6602671"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:29:59 -0800
X-CSE-ConnectionGUID: kd0falsCTPODB2aNUcdvrA==
X-CSE-MsgGUID: wMMXeeu6QKWHfD8Sh6ATwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17824831"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 00:29:58 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:29:57 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 00:29:57 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.31)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 00:29:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FnjhW+SLA2LfnqLKDbsjJYrV6F+JC1JQJhfUdA48MKS15vIAJBqWnsGh6QWmeqTKLZnndvRoG/CSjdkNSVy/JMO1Orc1Xy/1Lajmxco1mMU7/Bk5+m6er9vrJBQwujwhNLrhzhHPQSvdVU9WvVaODZE6yYcPz5NnH51+qrK4g3NsHM1t+XsN8DTjrbadJ6WPVstsWu8Pqx3AZtYT3C82xhFe/1UWSM3xjbWxivPF8o3nHE6PR9ZxB85MTDX6m+zqXTmiqLLdEc97lnnTwr7cp6DucNSZveQEHQUhE2U/hc2lDCdS6O91wjCv3/NJDlHVwe+0aKPFi1J6uqUAD1isHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n02rif/CsqGpULQ2t7CsWuOPRiZSzhxp6NhFcd2P2Ao=;
 b=VPpVJm7Vy5c56Xs3MYxOLZQdsPjjpkAaSFTF4SdsbnjqXu5RiV8dE2SxABc9e8vWdPEf/TAbjfI45Qt1xf+sWw5N2BOlVWHGDZGKP9sUWY1Kjes4p6nIxPXPMnPH2Ov1/YSlMVhk5wwP6vB/cwCvqeC09imoWSeI47S2bw01ZV8bm1qjtKkPX5hcfuABrF8N1zkKYwO7Z8l8btGmR3qKXf/FyoS4QRDYO2hSZD9om3jT/KbNhsRlb4sMrRIy7UCpHrQqJL4+Arh43DXeVSXu8BzSvNAbPlOr6quWQscy2Zn6uNFvWSKng+RQ2S0mmZ0gY17n6vxIjtCGaElT3UHaog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 SJ5PPF1FF629472.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::818)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Fri, 18 Dec
 2026 08:29:47 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 08:29:47 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, "B,
 Jeevan" <jeevan.b@intel.com>
Subject: Re: [PATCH i-g-t] tests/intel/kms_psr2_sf: Fix Early Transport check
 conditions
Thread-Topic: [PATCH i-g-t] tests/intel/kms_psr2_sf: Fix Early Transport check
 conditions
Thread-Index: AQHdjq85fBSMEAan5UqeZBKT0oRAc7didoCA
Date: Fri, 18 Dec 2026 08:29:47 +0000
Message-ID: <741ba75bb97f2a0924b974e49d8aa540fece48d5.camel@intel.com>
References: <20261218051739.1178797-1-jeevan.b@intel.com>
In-Reply-To: <20261218051739.1178797-1-jeevan.b@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|SJ5PPF1FF629472:EE_
x-ms-office365-filtering-correlation-id: bf1ce94c-e991-4d5f-6aec-08df5ce1138d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|261009223027099003|3023799007|38070700021|18002099003|22082099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: eNvXwsycGB44VL/AUAyLhxzK/prFK/1LhY2OVgBMtxdyEoj5rXdpfHUJkY1wBu7gT7k3hClb4OgcNapWX7TUe0R67+F6DogSYm+QF4/z4O51INvzsIgLONpDLBEG8Zf2AJybdpCijrTHphJkIJtvvTcHsxiJYBmSe/vlX6anfuiOm4D+/n6tSVvLQgNbf0OuAQwQXljjUgETATymLmxhmCN/PjNkCei4hW9rCaJVugsX2OI+74/3oZe8/sfsNZDRkW3ADkTQA9JWlQEHrGT8Qbwm38Itqoe0Oxx0RiPdGeftD7hR08mygQxWBBHXkPS3uqlGQdOft0Rpcxx/tmyc+nykRpV+sxPV/220FbWt31kepCj9a9ylVopueEkouRnhLEhE1M6ZGWI1K/AZwJH1+G1YXcfNLumrqTIwql8Gr4/bq8F0Mz+e6roiGcju6p5ZrzR//YQf4iVJYIWS+pL+BT9st5ncau8Yxpm6fi9v8eO3yQJEKjOGkp6PLWtXj8LdFYGhruwVInT/sme8r9NvUKSm51zgId1/AwS4k0/KOVT16HgiIf4ymPsfzJajbDs+Cf3n2tdwymqGQRzDcHJfl0Pi8Eh8l8BhKl7ASlLsFA0wA8Ug0LGx8sZQz8QgIIibBJCOpRmTmSIITqqqClrqhdH1qt4Bd5CMWFE58KNLArgKWSKygyr1RHZOctvrXrcSg6q1ylX8GwOZjhoCBdsuDIeKjKB+hXk3Xj4dbcFnyuQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(261009223027099003)(3023799007)(38070700021)(18002099003)(22082099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Y2RTekVhQTdlcmo5d2lYYkdHZG9SWFNZRnJFa1I1MjhTTWxhVGpMUElFUUlZ?=
 =?utf-8?B?SjZvRjFqOXBlM0lOaStOWFpUaFpHRXc2cXNGZTBDRFNaL1ppajNtYnl0Mmdl?=
 =?utf-8?B?UzNKTkFFK0RtY20xc3U5R3I5d0hXenNhV3c3WkowdXVuVmh0aG9iaHBPZExu?=
 =?utf-8?B?YjdUUGVxK1FzU21FV09zSVNjK1hjL3g5NEdGd3BTMDZHS29QTTZyMGFvSCtJ?=
 =?utf-8?B?VHFWcHRDWW1rcDlZYWhrYm0vbEZyenQyU3VtYmM0emxXNGdiQ0lRZk9oaGZy?=
 =?utf-8?B?SDM0eXRCZGcyTE5CYnJuVkJDZlJsbENHM2VKaWh3YzAxdStJU1FLMWhyaUxj?=
 =?utf-8?B?MEVwMWNNUkc1a3pkTXFEaENYM0NBelcyZ3BUb09vM1hhRHdnbUh5VVZySWNT?=
 =?utf-8?B?dXhsSXovdGJnbHZ0c3Nxa09tQnFCcEMreVZtcVJsL3BDR3laVUpCN3RrM09u?=
 =?utf-8?B?dUtPY2gra2RDWTNOT281dW9POHZlbzcrOElEVVl5VU5UQWU5NUU1bUV0RGZt?=
 =?utf-8?B?T2lxSFpZbHplV2M4NGlGKzZrUkhsS1g1NzR1U3RUbkxCaHZndVdrYmlXRGtH?=
 =?utf-8?B?Y1pBVEUrb1Uvdk5tVW9sOG41TDNSZklDZzhNRkhYZ0dDNVhoSUZENW45T2ls?=
 =?utf-8?B?Q1JhYTlBRDVBUWF2ZEZkZXVEb1pMYm1yU2hPaUZDQUhpUGZ0eHZ2Y01pU3M1?=
 =?utf-8?B?d1VOZHc3dTZQY0VjNVhVc3AwTGpDWG1LaG9VTDhHU0hIYnY2MjVRaU1LZ2t3?=
 =?utf-8?B?di9xY2J3ZkF3dXRWcFNFem5Ea1psSmQvQlpSK1FhZWJOTHVsZERjcWZmN2VC?=
 =?utf-8?B?UnNmTHlFQlcrWTUxYWExZVhoQTh4U1kxQmtueVl0QnVzOVlEWlQ4RlhlWEFM?=
 =?utf-8?B?eEpveWRTNkhyMm1nWDdYc3JSUk9pZzZzWVE2N0h0dzhjSlIwUjYzUFA5WDQr?=
 =?utf-8?B?RHBJQnJnKzZTU0NPQm1QblVSUzJiZmI1ZDA2NVpFdjRNWHdLRXlHTGl3RDY3?=
 =?utf-8?B?MGtNVXZvSkluTDh4clc4RktsWFQraGhuMXZjUCtrL0xIRlorZ011dERUenk4?=
 =?utf-8?B?Vzc3R251THhJT0krbW9rMnNWbHZVVWtqTWJ2N2laMCs2RG1kT1lHWGlZTGlm?=
 =?utf-8?B?ZmZ6SGdXaDdnOG9oc3dlSXk5d3hzZnh2Ukt5UFZnRXpkZmFjNndqYXhwcFVI?=
 =?utf-8?B?NFV1N2R6MEh5YWVudkovYVJrTk5VNkU1M0JYSVgrb3JVVk8ySzZxUTdlWkZv?=
 =?utf-8?B?aGZKYklrMEl0QlVNajE3bzNWMlJyZ2lwWTFXa0krSnF3QTExUHZET3A2eHNW?=
 =?utf-8?B?aUZHMjhaY1FSSTlzelVsUFBtKzNsMWk5MGxxNjlFOGJtdks2UEJrUlZXUVRh?=
 =?utf-8?B?emtpVlJTOTNUcjJocTkwMnJQcFBkRS9NT3E5dU9UOHh1cERZR05vTXVnUFh6?=
 =?utf-8?B?cjR5ckZIZVZwT2p4MjVUOXFybHllb1RuUE5yVDhMWXRlTHRKYTg0cTM5Z3Nm?=
 =?utf-8?B?Ykl2c25PRlEvc1pUS3lNT0wwTkZZK3R6eTB3OGtIZHpqbHNSR1paQnNseFFo?=
 =?utf-8?B?Y0pTRElXdzJmUWdFY3pvaEU2UTFpSjhqZ3VmUWhGL2NMazN3N1dZbGpCL0hh?=
 =?utf-8?B?SzFqem00R3AyT3d0L3ZTWGhHRllCNHZYSmM4NVMvUjVwNEZPbWd5VjFjeXpa?=
 =?utf-8?B?SENVdGtKSS8zYzY4VG9WbFZQbWRkdXJWaHJOenV6SnBZT1N3MUxxQ0pzczZl?=
 =?utf-8?B?NVA0R3c3RkRsQzhLRWFHVVdra20xRTgxWXZ0ZXQwM3YzTzB6RFJhOFRpcjRs?=
 =?utf-8?B?ZkY1OHJGUzRVcVR0TjllNHdqQzJPUE9kbHlsZU9vNDdpV2pKNkhsdTlnL1VG?=
 =?utf-8?B?WEtHamVBOUJQaFJLMDY0QnZYbzd1Nm5mNXZldlVRTnNzcUV0RXAvNVFmbWVV?=
 =?utf-8?B?Tkx3SkR1dlN4WHFKV3g4VU95cnZBcHVBUW9VYWtTaXd1UjZqSUZpdWNBOVBB?=
 =?utf-8?B?WDFLVXMydXRSUHdWek9saEllQXJVVVYwcXB3aUhuTldBUGUzTjJYV1VmY2Z2?=
 =?utf-8?B?bmFZdjZqVmJ6RFovZ0ViY2xEbXR5M01rV1FzcW0xQnVSRWp6Zis3alBkK1dy?=
 =?utf-8?B?OXppU0Jld0VNREt5Ni9kWElneXFHeWF3U0ZGTUxvdW5DNkMxSktrcEo0NkxX?=
 =?utf-8?B?YjJ0OWlEV0JKM00rS3NqK090RysxVXJKWEFVckRMcno3ZFZzNXMzWkxLa3ZC?=
 =?utf-8?B?ajlBNFoyK3pmNUM1MjF6VGJrakYzQVNPdEdHRkZyMk5XS2ViQW03dmt1b0ww?=
 =?utf-8?B?T0xLdXF2NlN4V3FLWmJqWnhqcm5DT1lMZ01TdlVyRE1kNUdNc1R1bVRkVHZX?=
 =?utf-8?Q?aWs9jFO9H/avrODY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B8546223F349BB4FBA084D8B95F2007E@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ok4XrMk6ApVnQHODV4ZxFgDOCrBU2kLuKuQ7eEKQmnspH7EOQVguDjZnPmbWm/XkMOt2KlpcgMwP0mIThFPbD9p0lVV8tNJ4mCKnJ8m/WrSmRMKcQY0AQzPjox1dylLsoVEb7BHCh5s5AltV59jshYBxdOzpi7En2hZFhlpg4niwRzZTdBUsMCt3UNRSDymHMocU/vhS5+QAGIoi+SI/4PdKH/W7vH09i/qvBjLvicSwuKAYsULiW9j5xi4ho5OBy9U++kt4T6y4Pk83slrOW/FWMlK/faCIRgM8DzaL4oZiscbLqjjm2Z99/d/9LmN+mB3zivtrTbZmJ7m5ZgrLcg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: bf1ce94c-e991-4d5f-6aec-08df5ce1138d
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 08:29:47.5019 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: c0FuE3eTo/jr6ueI/nY5kjEjep+xFc+aO9hDSPQvInZOKgP7yBE5fjuvnbD+c4OpYVIRbssY7+X1zpRS5XXLB51LKO6yigMqwhPD6wEe/hw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF1FF629472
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCAyMDI2LTEyLTE4IGF0IDEwOjQ3ICswNTMwLCBKZWV2YW4gQiB3cm90ZToNCj4gVGhl
IGtlcm5lbCBlbmFibGVzIEVhcmx5IFRyYW5zcG9ydCBvbmx5IG9uIGRpc3BsYXkgdmVyc2lvbiAy
MCsgYW5kLA0KPiBmb3INCj4gUGFuZWwgUmVwbGF5LCBvbmx5IHdoZW4gdGhlIHNpbmsgc3VwcG9y
dHMgaXQuIGlzX2V0X2NoZWNrX25lZWRlZCgpDQo+IGNoZWNrcyBuZWl0aGVyIGZvciBQUiBhbmQg
c2tpcHMgdGhlIGRpc3BsYXkgdmVyc2lvbiBjaGVjayBmb3IgUFNSMiwNCj4gc28gdGhlIHRlc3Qg
ZmFpbHMgb24gcGFuZWxzL3BsYXRmb3JtcyB3aGVyZSBFVCBpcyBub3QgZXhwZWN0ZWQuDQo+IA0K
PiBGaXhlczogMGFlODUyY2I1MGViICgidGVzdHMvaW50ZWwva21zX3BzcjJfc2Y6IERyb3AgRWFy
bHkgVHJhbnNwb3J0DQo+IGZsYWcgZnJvbSBkYXRhX3QiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBKZWV2
YW4gQiA8amVldmFuLmJAaW50ZWwuY29tPg0KPiAtLS0NCj4gwqB0ZXN0cy9pbnRlbC9rbXNfcHNy
Ml9zZi5jIHwgOCArKysrKy0tLQ0KPiDCoDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyks
IDMgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvdGVzdHMvaW50ZWwva21zX3BzcjJf
c2YuYyBiL3Rlc3RzL2ludGVsL2ttc19wc3IyX3NmLmMNCj4gaW5kZXggZmE3MDkwY2U4Li4zMmFi
NDk3MjkgMTAwNjQ0DQo+IC0tLSBhL3Rlc3RzL2ludGVsL2ttc19wc3IyX3NmLmMNCj4gKysrIGIv
dGVzdHMvaW50ZWwva21zX3BzcjJfc2YuYw0KPiBAQCAtMjM5LDE2ICsyMzksMTggQEAgdHlwZWRl
ZiBzdHJ1Y3Qgew0KPiDCoHN0YXRpYyBib29sIGlzX2V0X2NoZWNrX25lZWRlZChkYXRhX3QgKmRh
dGEpDQo+IMKgew0KPiDCoAkvKg0KPiAtCSAqIEVUIGlzIHN1cHBvcnRlZCBvbmx5IG9uIGVEUC4N
Cj4gKwkgKiBFVCBpcyBzdXBwb3J0ZWQgb25seSBvbiBlRFAgd2l0aCBkaXNwbGF5IHZlcnNpb24g
MjArLg0KPiDCoAkgKi8NCj4gwqAJaWYgKGRhdGEtPm91dHB1dC0+Y29uZmlnLmNvbm5lY3Rvci0+
Y29ubmVjdG9yX3R5cGUgIT0NCj4gLQnCoMKgwqAgRFJNX01PREVfQ09OTkVDVE9SX2VEUCkNCj4g
KwnCoMKgwqAgRFJNX01PREVfQ09OTkVDVE9SX2VEUCB8fA0KPiArCcKgwqDCoCBpbnRlbF9kaXNw
bGF5X3ZlcihkYXRhLT5kZXZpZCkgPCAyMCkNCj4gwqAJCXJldHVybiBmYWxzZTsNCj4gwqANCj4g
wqAJc3dpdGNoIChkYXRhLT5wc3JfbW9kZSkgew0KPiDCoAljYXNlIFBSX01PREVfU0VMX0ZFVENI
Og0KPiDCoAljYXNlIFBSX01PREVfU0VMX0ZFVENIX0VUOg0KPiAtCQlyZXR1cm4gdHJ1ZTsNCj4g
KwkJcmV0dXJuIHBzcl9zaW5rX3N1cHBvcnQoZGF0YS0+ZHJtX2ZkLCBkYXRhLQ0KPiA+ZGVidWdm
c19mZCwNCj4gKwkJCQkJUFJfTU9ERV9TRUxfRkVUQ0hfRVQsIGRhdGEtDQo+ID5vdXRwdXQpOw0K
DQplRFAgUGFuZWwgUmVwbHkgaXMgbm90IHN1cHBvc2VkIHRvIGJlIGVuYWJsZWQgaWYgRWFybHkg
VHJhbnNwb3J0IGlzIG5vdA0Kc3VwcG9ydGVkIC0+IEkgdGhpbmsgdGhpcyBzaG91bGRuJ3QgYmUg
Y29uZGl0aW9uYWwgdG8gZGlzcGxheSBzdXBwb3J0Lg0KDQpCUiwNCkpvdW5pIEjDtmdhbmRlcg0K
DQo+IMKgCWNhc2UgUFNSX01PREVfMjoNCj4gwqAJY2FzZSBQU1JfTU9ERV8yX1NFTF9GRVRDSDoN
Cj4gwqAJY2FzZSBQU1JfTU9ERV8yX0VUOg0K
