Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28CA606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 09:51:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JohT2ZqT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5984C10E05E;
	Wed, 30 Dec 2026 09:51:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5907510E05E
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 09:50:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798624214; x=1830160214;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=IwCk6gxSsbl+uEPAgZK/LKkRIf8DtMvvRrQ+kvNa7jc=;
 b=JohT2ZqT1hZrJ7KE+PoGvQCempKel+9Z58a1oSMWOm+f42UbdsuGzj9f
 dEgyvSRJwDk4oLKlVmV1wuCUGAhVVfCfjtk6YyglY+v3EpXckjMwnN8p3
 pWulr8U9i5lcKRLFV8C9dCSrQkKBvbd6rDg0lnjy3DNQenxIxRuVXTbdn
 h5jtwrxmEhi/pd5tN1RC5ZQvVu5SZc8CEvCzehWPaEPxhyhmy5C8/WQ6O
 +ShnpR5p2IoDGt4dfTczktKBhegI78s/V0dC0qv5NjwLoPd17lLM92zdC
 BiFwpXGBkjdE/LMKv7/a4mTlxGrKBUwpCNN+oTaDfYjnCH1d/bGwUc3Y1 Q==;
X-CSE-ConnectionGUID: aEItDjuzQfSqCwtu8vcMog==
X-CSE-MsgGUID: pHTQNle8QxmCielWnc4zbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7438805"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7438805"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:50:14 -0800
X-CSE-ConnectionGUID: IbZr58gDRcS310dpnZnqLw==
X-CSE-MsgGUID: xLXKhsz1SBux1zZKzBewtA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="21359206"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:50:13 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:50:12 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:50:12 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.51) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:50:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NonaWCYVhR2FoxVB2VIJAwl1eKQkOjixA8XaeHmyiphz2jvuVVfQ/AQGkgUbI+unZt0cOCN+PzEmYAT+pb6oT3IATkNkp02RaqwraThCGQj7SLej2c6BVme9dCIDalhDmembF9tJCOW6x08aFGrTA/hfitil3g6yZKjGRa7z6A0BhVmLkSrcp+aCOuiOIKE0QQY5/DjdIdjmEn0j/oJ2RId1Fhhe5DNSw3yFJxVNsr13gAGq0BwmWRJsMVjZzJFdaaUxvESrBNQ0riSN0ICBoG/DsOiiSgtyeVzNoN/pLM2Wu0VrhcgMcDhyePHQ9fQtyQAEsooDSYd5D5FZcX0LRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IwCk6gxSsbl+uEPAgZK/LKkRIf8DtMvvRrQ+kvNa7jc=;
 b=kLZQczNdHPpmtIUudDrZRVvOWpaAChtjZ0zHjp2kg1ckOIq+HIryhImIXIfIo6QVHX6YqwDKr6ox1P9YMxVGL7xcNZxyhFVwMiZ63HZhfPGJQFDBOT9+Unqplq2Xm0UADUM2MlpsO1joQEYxc8R2gwaWYDKBTKQWibaD/ic3hf6LCqIOt5uDxW3CEsqdQUYbvhGlMWCl1yqmPJN+V/g2hTZu7TJso4rdDRt80MlJmPeqL7BwjJ2OwNZxJi7/6zXkf4XO75bzFHRHoeaMuUASD3YkxuapYLqMxAzLDosY+sRh+IiOWvz8xkL2+M7SAje8qus8TB/g0aT8kxor46ogqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH8PR11MB280672.namprd11.prod.outlook.com (2603:10b6:610:32d::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 09:50:09 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 09:50:08 +0000
Date: Wed, 30 Dec 2026 10:50:04 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t v2 2/9] lib/xe/xe_sriov_vgpu_blob: Add VGPU
 profiles blob builder
Message-ID: <20261230095004.thybysnzuzvencuq@intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
 <20261229161920.209569-3-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229161920.209569-3-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: TLZP290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH8PR11MB280672:EE_
X-MS-Office365-Filtering-Correlation-Id: a349b7af-b96e-4088-1fcf-08df665a4a37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261223233116899003|18002099003|22082099003|10067099003|261021121427099003|261021130227099003|261021123027099003|261021135927099003|261021133027099003|261026135527099003|261022105027099003|261022115727099003|261026121527099003|261026140227099003|261022075727099003|261026130827099003|261009223027099003|261022113327099003|261028144727099003|261102123227099003|6133799003|4143699003|5023799004|56012099006|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: r2hXbh54o8Toyc8DMcC95BLJhbUS1lwyNaD/j3sQ8I5IVtDlb79LA2/yVO2X5BgqO8SHVPoTfBcYKUXNOA7C/mLZmfgwrysEpLu0L7JY6NZEp8ZVwS7af1oAN2jWpSfqcwPxH02F5LI/mEoLqz6uNraNcj2Sjbw+Z8qzI7olcaBLRkY7ZTbAT5+BSKy71hUjcF2t3v5jUqxelXircMBOsN5L63l6mm8d7JgNEJC9vKi71YMHweO1o1E/VAHGclTbfCPZAsdN5EOPa5mg/v4xP1Jot2vH373YRhiAM5giBLn1NE8TMNcstHHVvTn1MTztDtJRuRE5EGuFtVZyj1w7e/QX/AAumVdz7jd4i5LJHXDCGLZAcYhAKtG8u+bzh/h5dbUqR1anYtTE+6ImkTklA7pXscpMcAZdsB0NBK1xBWtPK/SSkvljzp0S3h6XVHFvbecW7eoVJ/WhCdS2Mtm3ZxuZ35+cbec1mRnw1f4XUVF4lNM/zCD4kju5M3Fmqd7ZT+wYy59SPWeBIycd5YoTbPGOZHWxei/e/LlvRjslvLCmr4D23p/DZCiQne5mVAecty1EMxeC0Veo1kWqFe/KDakD+xrQSq2GfYsn0mhS5yZnR4iWVzllrBLm86RgRSCEAepOSIBHGVo9MmGYJvwpymKLGVkI1mH5z4biVIehMjU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261223233116899003)(18002099003)(22082099003)(10067099003)(261021121427099003)(261021130227099003)(261021123027099003)(261021135927099003)(261021133027099003)(261026135527099003)(261022105027099003)(261022115727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261026130827099003)(261009223027099003)(261022113327099003)(261028144727099003)(261102123227099003)(6133799003)(4143699003)(5023799004)(56012099006)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dFlKOUYxajYzN2hqV001b01tVi9uOWlmTUczcDN0Wm5zSjVVU0RGeXh2cWsz?=
 =?utf-8?B?Sllkb3BiWk5MV2VUckFWZUZPdy9xZVZ6VlJQOWRnaUdLVFhKM1piOFpnSnRy?=
 =?utf-8?B?dWhmS2RxUlAyQUlid204TmR3cjBYQlluRkxYT3FDNTRLYzVxVS9DQU03Ky9H?=
 =?utf-8?B?bXJxcmtUNXc1ZGFTNFBRZDBXY1JML3ZhRlVibElvRjdkVURoTVdHanM5R2Nx?=
 =?utf-8?B?S0hvbU1QbFEwaFM4bWZFSGVZQ3FLY0lnVWd5VXRUNlBHYS9vaGJ4Zm5JVWc4?=
 =?utf-8?B?T0RkcGw2VDRVOXdiRmpNbUh4bFZrNUdoZTQzZWEwODNybWRlT21XSHlVV0JX?=
 =?utf-8?B?MWpQSWNRcUJLOVBxQnN3SEd0V0NubVdhU29KaDlPb2JKdmZ4OU1UL3JHS2lo?=
 =?utf-8?B?UzFqMzBKVUlGSEdJQ1gxTCtQYkxWTEtBQ3h1VUFkVTVGOUwzOEhqSzdFbGd0?=
 =?utf-8?B?RVZ1K1RGKzV1OVl1ZWRaMitra1hYQkpjcXl4aFg2eHJlUkdWODFiVDVaaE40?=
 =?utf-8?B?dUpyWjdNRHIvVUd5UkJnWnF0UlY4WGdydExYRjNBRVIzdWdVY01qNHNLeUxU?=
 =?utf-8?B?M0FGbElVaGZDQ2NDQ2s0ODBOaG1rV3daQlFjbkVVYXVsaThTZzN5d0hYTFNs?=
 =?utf-8?B?ZzFjV1lSTmsxeG5rem9sTnlnNGxSNS9sVUhibkl4LzdidWZhYXdlWURPTjRP?=
 =?utf-8?B?VUZZcmlIMGI5R0NUQmhhZTRlZUlhdjVFV3VwMURFeUNuNUlXV1owd1hYRVgv?=
 =?utf-8?B?U2NwSmFqa1MzZlNIMkVUc2pkQllqUUtobWE5dExlcG1nRGVnTlk4RXBHZ2RV?=
 =?utf-8?B?cXR4b2NFY1F6SlBnNXI0VFR4cDFRYkRrVDZIeTNTajUrcHIrNEpYNnV3d21V?=
 =?utf-8?B?My9GTEhHMWFvUHNHYmo3UEdZUmR5Y1RJMFh4emMzbVdRK2k5WDN3LzdNQ1Uz?=
 =?utf-8?B?SWZCWUdQcXRmQTlWWU9kK0x0bU5EdXQxN09OZmpXU2lUWGV6SjVYcU52ZU52?=
 =?utf-8?B?eVlUaFJCVEtEVklBY3Y5alVtYXFiNHFreHYvUU1TVjlGL2pLV0hOUFVsdHJD?=
 =?utf-8?B?L3Zod0hYYjVpRHptblMzZkUvN3ZYTzd4OVM4RlF5Y0V5OHdTNGlzbnZjVXcx?=
 =?utf-8?B?L2l1K1M2MzN1QWk3L1dLbDlUSnE0bW9zclBpTlRxcW5oaFRIZWFtcTFVODJ1?=
 =?utf-8?B?NWRoaVNMOXZGWjJhMlMxV3N1L095U0ZKcm1nZmFmbVd4cS9mTC96a3ZpME9i?=
 =?utf-8?B?ajZuTXAydFpxWW9vUHpxNnp5RFZSYldKVVVGdXJjVnByNUFZS2dVVStsK0kr?=
 =?utf-8?B?dW5sSFJYME1jK2NYNXo4U0ZvazgybzhaUnFrcEFNOEd1V2MrT0NaVm9XT25a?=
 =?utf-8?B?aHhHYkg1UkRaSHdweThOUFVsQ3doUERMaDA1QzUzOHBXUFpUV0RkUHphN1pU?=
 =?utf-8?B?MGtVQnBGemJuL2I0VGwyQVc1TlkzcWl1eWo3YVJuTjl0K1FrdFJHR1g1dlJk?=
 =?utf-8?B?YUVrcmpFSzJhZjdXQ3lHY0JrOVRvWFJvcGZkMytRY1VYczg2cU9uVWcxS09x?=
 =?utf-8?B?RUpPWDdxZXNoeWZ3L05JQklVdk52MXJqTzJiTTFEOWZ4anVXL21TUkIwUC82?=
 =?utf-8?B?aU1EdGw2NmpNZGJYdmNtRVpHNitzR3JyUWZEVEJjQzJjQ3BML0EvUjNYRWxT?=
 =?utf-8?B?dlBXcU5rd3JWaWxsTFllQmczbFRSYmNvTUNIdEVtN1RLNUdFc3ZObnFoN2lp?=
 =?utf-8?B?YWhDMDFHS3JkdTJpMUtpZ3VsWmo0YnIxeXJKbUFnc2hIL2NLZTdOV2pRZjN3?=
 =?utf-8?B?VHdmaURFWm51UU9QUnF0MzA3NUtlVnlpTFkwYmZsNERkVWwvRHhnTE9sblBB?=
 =?utf-8?B?ZjBIbFNSVWI4NHBzeU9ESUc5QzhlOHpQNjJyODQrZkV5ZjRQTE1qTjZNYlVN?=
 =?utf-8?B?V09GNEhyNXRxRVE0WVZrVUFDWjVMc2dCTjBRUjZEc1FQdUxhZmdac3FBTnpj?=
 =?utf-8?B?WVJFYlBQQ2JHM1RiS0FSYmVoZVBVRDgrNks3eEx0QWVyZS92ZTNTRDVFckMr?=
 =?utf-8?B?eEdqWDloOEZNNnYyajh0M09YcTdnTGc1N0xwVVBJNElWZmI4RjNzOTlSb2lW?=
 =?utf-8?B?VmVRRmtOMDVQYmFtRlZTOVIzZUFpRUE4cUlCM0hUK0o4SDRSQ2hZaXRCQ3I4?=
 =?utf-8?B?Z3RCWmdQWGVicUxkQW1KNmJYZ2lJNGVueXRtc0g4cVozeUJyd29HN05kMlBH?=
 =?utf-8?B?WWcwYnRoNkZMcWlTdkxydno5UFM3czVOSWgyMVF5MEQzUGdjOEgyZDVVTGl2?=
 =?utf-8?B?Q0hTSGFuTFF2cEQyY0lLS1JPTklxVFdacUFyL3NCSnpKWXNiNVpDOVpiQ3dC?=
 =?utf-8?Q?4g4iuXvg1eXYOS8k=3D?=
X-Exchange-RoutingPolicyChecked: MeEQwfuUSIbLnHVCH3nktKDVmiphLlZG37/mFfaIjLTbIPlP1gYoaKJGTw117x5eS6/e/QUH5Q1vJWKu2Mt2StWbK0WZhnGegS5rTZBgQRtIGzlhwJ+BKAaGtOVn5qKCKeBbxh17AJ6vug1/jmEguBqbviTTgoM+hiSL5mW09X/jXH5tpP1wGPm997ocumNSgh7q3fdfB9HosIklv74S2zJYO/zvHhjaTY36bStBEpkXurntoFSGulkxJW2sLRG+PtAE0X7UcKiPLiXFNYI6UoVQ+Jvy06TquwdP40G/GUbGOSkgBu6TXIJlDSVhTdL8x7XKY1TCQMhKpb3HybYkEw==
X-MS-Exchange-CrossTenant-Network-Message-Id: a349b7af-b96e-4088-1fcf-08df665a4a37
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:50:08.9147 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uzhOR6jhkhBOPMO2FIkfNuizQmoaKetp9EvAAq7Xsy/j31F2cMam+0Oj+O9N2H/RVnFuXkvJhOvcfmdytugYuJE0E6ARSrQgTgKPEqPlve8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH8PR11MB280672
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

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-29 17:19:12 +0100]:
> The Xe PF driver can import VGPU profile definitions from a binary
> blob encoded as nested GuC-style KLVs. To test that interface we need
> a way to produce such blobs, both valid ones and intentionally
> malformed ones.
> 
> Add a builder that can encode the blob version and the profile
> definitions described by struct xe_vgpu_profile_def. To support
> negative testing, the definition can list any KLVs to omit, including
> the optional ones, so tests can check what the driver really requires.
> The encoder can also duplicate selected KLVs, set reserved bits in
> device IDs, add an unknown KLV, or encode a name or a description
> without the terminating NUL, so it takes exactly as many dwords as it
> has characters. The raw KLV and dword helpers allow tests to craft
> other malformed layouts.
> 
> The KLV keys mirror the driver ABI described in the kernel
> xe_sriov_pf_profiles.c and abi/xe_driver_klvs_abi.h.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>



> ---
> v2:
>   - Replace the XE_VGPU_FLAW_OMIT_* flaws with a generic omit mask in the
>     profile definition, so any KLV can be dropped (Piotr)
>   - Add flaws to encode a name or description without the terminating NUL
>   - Make xe_vgpu_blob_add_dwords() safe for zero length (Piotr)
> ---
>  lib/meson.build             |   1 +
>  lib/xe/xe_sriov_vgpu_blob.c | 240 ++++++++++++++++++++++++++++++++++++
>  lib/xe/xe_sriov_vgpu_blob.h | 187 ++++++++++++++++++++++++++++
>  3 files changed, 428 insertions(+)
>  create mode 100644 lib/xe/xe_sriov_vgpu_blob.c
>  create mode 100644 lib/xe/xe_sriov_vgpu_blob.h
> 
> diff --git a/lib/meson.build b/lib/meson.build
> index c34917bf2..f041908d8 100644
> --- a/lib/meson.build
> +++ b/lib/meson.build
> @@ -140,6 +140,7 @@ lib_sources = [
>  	'xe/xe_sriov_admin.c',
>  	'xe/xe_sriov_debugfs.c',
>  	'xe/xe_sriov_provisioning.c',
> +	'xe/xe_sriov_vgpu_blob.c',
>  	'xe/xe_util.c',
>  	'xe/xe_wa.c',
>  
> diff --git a/lib/xe/xe_sriov_vgpu_blob.c b/lib/xe/xe_sriov_vgpu_blob.c
> new file mode 100644
> index 000000000..284fb6b75
> --- /dev/null
> +++ b/lib/xe/xe_sriov_vgpu_blob.c
> @@ -0,0 +1,240 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <stdlib.h>
> +#include <string.h>
> +
> +#include "igt_aux.h"
> +#include "igt_core.h"
> +#include "xe/xe_sriov_vgpu_blob.h"
> +
> +/**
> + * SECTION:xe_sriov_vgpu_blob
> + * @short_description: VGPU profiles blob builder
> + * @title: Xe SR-IOV VGPU profiles blob
> + * @include: xe/xe_sriov_vgpu_blob.h
> + *
> + * Helpers to encode VGPU profile definitions into the binary blob that can be
> + * imported by the Xe PF driver, including helpers to produce intentionally
> + * malformed blobs for negative testing.
> + */
> +
> +#define KLV_KEY_SHIFT	16
> +
> +static uint32_t klv_header(uint16_t key, uint16_t len)
> +{
> +	return ((uint32_t)key << KLV_KEY_SHIFT) | len;
> +}
> +
> +/**
> + * xe_vgpu_blob_init - Initialize an empty blob
> + * @blob: the blob
> + */
> +void xe_vgpu_blob_init(struct xe_vgpu_blob *blob)
> +{
> +	memset(blob, 0, sizeof(*blob));
> +}
> +
> +/**
> + * xe_vgpu_blob_fini - Release the blob memory
> + * @blob: the blob
> + */
> +void xe_vgpu_blob_fini(struct xe_vgpu_blob *blob)
> +{
> +	free(blob->dw);
> +	memset(blob, 0, sizeof(*blob));
> +}
> +
> +/**
> + * xe_vgpu_blob_size - Get the blob size in bytes
> + * @blob: the blob
> + *
> + * Return: number of bytes of the blob.
> + */
> +size_t xe_vgpu_blob_size(const struct xe_vgpu_blob *blob)
> +{
> +	return blob->len * sizeof(uint32_t);
> +}
> +
> +/**
> + * xe_vgpu_blob_add_dwords - Append raw dwords to the blob
> + * @blob: the blob
> + * @dw: dwords to append
> + * @len: number of dwords
> + */
> +void xe_vgpu_blob_add_dwords(struct xe_vgpu_blob *blob, const uint32_t *dw, size_t len)
> +{
> +	if (!len)
> +		return;
> +
> +	if (blob->len + len > blob->cap) {
> +		size_t cap = blob->cap ? blob->cap : 64;
> +
> +		while (cap < blob->len + len)
> +			cap *= 2;
> +		blob->dw = realloc(blob->dw, cap * sizeof(*blob->dw));
> +		igt_assert(blob->dw);
> +		blob->cap = cap;
> +	}
> +
> +	memcpy(blob->dw + blob->len, dw, len * sizeof(*dw));
> +	blob->len += len;
> +}
> +
> +/**
> + * xe_vgpu_blob_add_klv - Append a KLV to the blob
> + * @blob: the blob
> + * @key: KLV key
> + * @value: KLV value dwords
> + * @len: number of dwords in @value
> + */
> +void xe_vgpu_blob_add_klv(struct xe_vgpu_blob *blob, uint16_t key,
> +			  const uint32_t *value, uint16_t len)
> +{
> +	uint32_t hdr = klv_header(key, len);
> +
> +	xe_vgpu_blob_add_dwords(blob, &hdr, 1);
> +	if (len)
> +		xe_vgpu_blob_add_dwords(blob, value, len);
> +}
> +
> +/**
> + * xe_vgpu_blob_add_version - Append the blob version KLV
> + * @blob: the blob
> + * @major: major version
> + * @minor: minor version
> + */
> +void xe_vgpu_blob_add_version(struct xe_vgpu_blob *blob, uint16_t major, uint16_t minor)
> +{
> +	uint32_t v = ((uint32_t)major << 16) | minor;
> +
> +	xe_vgpu_blob_add_klv(blob, XE_VGPU_KLV_BLOB_VERSION, &v, 1);
> +}
> +
> +static void add_u32(struct xe_vgpu_blob *blob, uint16_t key, uint32_t val)
> +{
> +	xe_vgpu_blob_add_klv(blob, key, &val, 1);
> +}
> +
> +static void add_u64(struct xe_vgpu_blob *blob, uint16_t key, uint64_t val)
> +{
> +	uint32_t v[2] = { (uint32_t)val, (uint32_t)(val >> 32) };
> +
> +	xe_vgpu_blob_add_klv(blob, key, v, 2);
> +}
> +
> +static void add_string(struct xe_vgpu_blob *blob, uint16_t key, const char *str, bool nul)
> +{
> +	size_t len = strlen(str) + (nul ? 1 : 0);
> +	size_t dwords = DIV_ROUND_UP(len, sizeof(uint32_t));
> +	uint32_t *buf = calloc(dwords, sizeof(*buf));
> +
> +	igt_assert(buf);
> +	memcpy(buf, str, len);
> +	igt_assert(dwords <= UINT16_MAX);
> +	xe_vgpu_blob_add_klv(blob, key, buf, dwords);
> +	free(buf);
> +}
> +
> +static void add_group(struct xe_vgpu_blob *blob, uint16_t key, const struct xe_vgpu_blob *inner)
> +{
> +	igt_assert(inner->len <= UINT16_MAX);
> +	xe_vgpu_blob_add_klv(blob, key, inner->dw, inner->len);
> +}
> +
> +/**
> + * xe_vgpu_blob_add_profile_flawed - Append an intentionally defective VGPU profile
> + * @blob: the blob
> + * @def: the profile definition
> + * @flaws: bitmask of &enum xe_vgpu_profile_flaw to inject
> + *
> + * The profile is encoded as a XE_VGPU_KLV_PROFILE group KLV, with the defects
> + * described by @flaws injected during encoding. Intended for negative testing.
> + */
> +void xe_vgpu_blob_add_profile_flawed(struct xe_vgpu_blob *blob,
> +				     const struct xe_vgpu_profile_def *def,
> +				     unsigned int flaws)
> +{
> +	const unsigned int f = flaws;
> +	const unsigned int o = def->omit;
> +	struct xe_vgpu_blob profile, pf, vf;
> +	unsigned int n;
> +
> +	xe_vgpu_blob_init(&profile);
> +	xe_vgpu_blob_init(&pf);
> +	xe_vgpu_blob_init(&vf);
> +
> +	/* PF config */
> +	if (!(o & XE_VGPU_OMIT_PF_EQ))
> +		add_u32(&pf, XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM, def->pf.eq);
> +	if (!(o & XE_VGPU_OMIT_PF_PT))
> +		add_u32(&pf, XE_VGPU_KLV_VF_CFG_PREEMPT_TIMEOUT, def->pf.pt);
> +	if (!(o & XE_VGPU_OMIT_PF_PRIO))
> +		add_u32(&pf, XE_VGPU_KLV_VF_CFG_SCHED_PRIORITY, def->pf.priority);
> +
> +	/* VF config */
> +	if (!(o & XE_VGPU_OMIT_VF_EQ))
> +		add_u32(&vf, XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM, def->vf.eq);
> +	if (!(o & XE_VGPU_OMIT_VF_PT))
> +		add_u32(&vf, XE_VGPU_KLV_VF_CFG_PREEMPT_TIMEOUT, def->vf.pt);
> +	if (!(o & XE_VGPU_OMIT_VF_PRIO))
> +		add_u32(&vf, XE_VGPU_KLV_VF_CFG_SCHED_PRIORITY, def->vf.priority);
> +	if (!(o & XE_VGPU_OMIT_VF_GGTT))
> +		add_u64(&vf, XE_VGPU_KLV_VF_CFG_GGTT_SIZE, def->vf.ggtt_size);
> +	if (!(o & XE_VGPU_OMIT_VF_VRAM))
> +		add_u64(&vf, XE_VGPU_KLV_VF_CFG_LMEM_SIZE, def->vf.vram_size);
> +	if (!(o & XE_VGPU_OMIT_VF_CTXS))
> +		add_u32(&vf, XE_VGPU_KLV_VF_CFG_NUM_CONTEXTS, def->vf.num_ctxs);
> +	if (!(o & XE_VGPU_OMIT_VF_DBS))
> +		add_u32(&vf, XE_VGPU_KLV_VF_CFG_NUM_DOORBELLS, def->vf.num_dbs);
> +	if (f & XE_VGPU_FLAW_DUP_VF_EQ)
> +		add_u32(&vf, XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM, def->vf.eq);
> +
> +	/* profile */
> +	if (!(o & XE_VGPU_OMIT_NAME))
> +		add_string(&profile, XE_VGPU_KLV_NAME_ID, def->name,
> +			   !(f & XE_VGPU_FLAW_NAME_NO_NUL));
> +	if (f & XE_VGPU_FLAW_DUP_NAME)
> +		add_string(&profile, XE_VGPU_KLV_NAME_ID, def->name, true);
> +	if (!(o & XE_VGPU_OMIT_DEVIDS)) {
> +		uint32_t ids[XE_VGPU_KLV_DEVIDS_MAX] = {};
> +
> +		igt_assert(def->num_devids && def->num_devids <= XE_VGPU_KLV_DEVIDS_MAX);
> +		for (n = 0; n < def->num_devids; n++)
> +			ids[n] = def->devids[n];
> +		if (f & XE_VGPU_FLAW_DEVID_MBZ)
> +			ids[0] |= 1u << 16;
> +		xe_vgpu_blob_add_klv(&profile, XE_VGPU_KLV_DEVIDS, ids, def->num_devids);
> +	}
> +	if (!(o & XE_VGPU_OMIT_NUM_VFS))
> +		add_u32(&profile, XE_VGPU_KLV_NUM_VFS, def->num_vfs);
> +	if (def->desc)
> +		add_string(&profile, XE_VGPU_KLV_DESCRIPTION, def->desc,
> +			   !(f & XE_VGPU_FLAW_DESC_NO_NUL));
> +	if (!(o & XE_VGPU_OMIT_PF_CONFIG))
> +		add_group(&profile, XE_VGPU_KLV_PF_CONFIG, &pf);
> +	if (!(o & XE_VGPU_OMIT_VF_CONFIG))
> +		add_group(&profile, XE_VGPU_KLV_VF_CONFIG, &vf);
> +	if (f & XE_VGPU_FLAW_UNKNOWN_KLV)
> +		add_u32(&profile, 0xf0ff, 1);
> +
> +	add_group(blob, XE_VGPU_KLV_PROFILE, &profile);
> +
> +	xe_vgpu_blob_fini(&vf);
> +	xe_vgpu_blob_fini(&pf);
> +	xe_vgpu_blob_fini(&profile);
> +}
> +
> +/**
> + * xe_vgpu_blob_add_profile - Append an encoded VGPU profile to the blob
> + * @blob: the blob
> + * @def: the profile definition
> + *
> + * The profile is encoded as a XE_VGPU_KLV_PROFILE group KLV.
> + */
> +void xe_vgpu_blob_add_profile(struct xe_vgpu_blob *blob, const struct xe_vgpu_profile_def *def)
> +{
> +	xe_vgpu_blob_add_profile_flawed(blob, def, 0);
> +}
> diff --git a/lib/xe/xe_sriov_vgpu_blob.h b/lib/xe/xe_sriov_vgpu_blob.h
> new file mode 100644
> index 000000000..fbc5809c2
> --- /dev/null
> +++ b/lib/xe/xe_sriov_vgpu_blob.h
> @@ -0,0 +1,187 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef __XE_SRIOV_VGPU_BLOB_H__
> +#define __XE_SRIOV_VGPU_BLOB_H__
> +
> +#include <stdbool.h>
> +#include <stddef.h>
> +#include <stdint.h>
> +
> +/*
> + * VGPU profiles blob format, as accepted by the Xe PF driver.
> + *
> + * The blob is a stream of little-endian 32-bit KLVs (key, length, value),
> + * where the 16 MSB of the first dword is the key and the 16 LSB is the number
> + * of value dwords that follow. The profile definitions are nested KLVs:
> + *
> + *   XE_VGPU_KLV_BLOB_VERSION
> + *   XE_VGPU_KLV_PROFILE
> + *     XE_VGPU_KLV_NAME_ID, _DEVIDS, _NUM_VFS, _DESCRIPTION
> + *     XE_VGPU_KLV_PF_CONFIG
> + *       GUC_KLV_VF_CFG_{EXEC_QUANTUM,PREEMPT_TIMEOUT,SCHED_PRIORITY}
> + *     XE_VGPU_KLV_VF_CONFIG
> + *       GUC_KLV_VF_CFG_{EXEC_QUANTUM,PREEMPT_TIMEOUT,SCHED_PRIORITY,
> + *                       GGTT_SIZE,LMEM_SIZE,NUM_CONTEXTS,NUM_DOORBELLS}
> + *
> + * See "VGPU Profile Blob Format" in drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
> + * and "Xe Driver KLVs" in drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h.
> + */
> +#define XE_VGPU_KLV_PROFILE		0xf0c0u
> +#define XE_VGPU_KLV_NAME_ID		0xf0c1u
> +#define XE_VGPU_KLV_NUM_VFS		0xf0c2u
> +#define XE_VGPU_KLV_DESCRIPTION		0xf0c3u
> +#define XE_VGPU_KLV_PF_CONFIG		0xf0c4u
> +#define XE_VGPU_KLV_VF_CONFIG		0xf0c5u
> +#define XE_VGPU_KLV_BLOB_VERSION	0xf0c6u
> +#define XE_VGPU_KLV_DEVIDS		0xf0c7u
> +
> +#define XE_VGPU_KLV_NAME_MAX_CHARS	15
> +#define XE_VGPU_KLV_DESC_MAX_CHARS	255
> +#define XE_VGPU_KLV_DEVIDS_MAX		64
> +
> +#define XE_VGPU_BLOB_VERSION_MAJOR	1
> +#define XE_VGPU_BLOB_VERSION_MINOR	0
> +
> +#define XE_VGPU_BLOB_MAX_SIZE		(64 * 1024)
> +#define XE_VGPU_PROFILES_MAX		64
> +
> +#define XE_VGPU_KLV_VF_CFG_GGTT_SIZE		0x0002u
> +#define XE_VGPU_KLV_VF_CFG_LMEM_SIZE		0x0003u
> +#define XE_VGPU_KLV_VF_CFG_NUM_CONTEXTS		0x0004u
> +#define XE_VGPU_KLV_VF_CFG_NUM_DOORBELLS	0x0006u
> +#define XE_VGPU_KLV_VF_CFG_EXEC_QUANTUM		0x8a01u
> +#define XE_VGPU_KLV_VF_CFG_PREEMPT_TIMEOUT	0x8a02u
> +#define XE_VGPU_KLV_VF_CFG_SCHED_PRIORITY	0x8a0cu
> +
> +/**
> + * struct xe_vgpu_blob - growable VGPU profiles blob under construction
> + * @dw: blob content as an array of dwords
> + * @len: number of dwords in use
> + * @cap: number of dwords allocated
> + */
> +struct xe_vgpu_blob {
> +	uint32_t *dw;
> +	size_t len;
> +	size_t cap;
> +};
> +
> +/**
> + * enum xe_vgpu_omit - KLVs that are not emitted for a generated profile
> + * @XE_VGPU_OMIT_NAME: don't emit the name KLV
> + * @XE_VGPU_OMIT_DEVIDS: don't emit the device IDs KLV
> + * @XE_VGPU_OMIT_NUM_VFS: don't emit the number of VFs KLV
> + * @XE_VGPU_OMIT_PF_CONFIG: don't emit the whole PF configuration group
> + * @XE_VGPU_OMIT_VF_CONFIG: don't emit the whole VF configuration group
> + * @XE_VGPU_OMIT_PF_EQ: don't emit the PF execution quantum
> + * @XE_VGPU_OMIT_PF_PT: don't emit the PF preemption timeout
> + * @XE_VGPU_OMIT_PF_PRIO: don't emit the PF scheduling priority
> + * @XE_VGPU_OMIT_VF_EQ: don't emit the VF execution quantum
> + * @XE_VGPU_OMIT_VF_PT: don't emit the VF preemption timeout
> + * @XE_VGPU_OMIT_VF_PRIO: don't emit the VF scheduling priority
> + * @XE_VGPU_OMIT_VF_GGTT: don't emit the VF GGTT size
> + * @XE_VGPU_OMIT_VF_VRAM: don't emit the VF VRAM size
> + * @XE_VGPU_OMIT_VF_CTXS: don't emit the VF number of contexts
> + * @XE_VGPU_OMIT_VF_DBS: don't emit the VF number of doorbells
> + * @XE_VGPU_OMIT_OPTIONAL: all KLVs that the driver doesn't require on any
> + *                         device, the description is omitted by setting
> + *                         &xe_vgpu_profile_def.desc to NULL
> + *
> + * Whether omitting a KLV makes the profile invalid depends on the driver, see
> + * "DOC: VGPU Profile Blob Format" there.
> + */
> +enum xe_vgpu_omit {
> +	XE_VGPU_OMIT_NAME	= 1 << 0,
> +	XE_VGPU_OMIT_DEVIDS	= 1 << 1,
> +	XE_VGPU_OMIT_NUM_VFS	= 1 << 2,
> +	XE_VGPU_OMIT_PF_CONFIG	= 1 << 3,
> +	XE_VGPU_OMIT_VF_CONFIG	= 1 << 4,
> +	XE_VGPU_OMIT_PF_EQ	= 1 << 5,
> +	XE_VGPU_OMIT_PF_PT	= 1 << 6,
> +	XE_VGPU_OMIT_PF_PRIO	= 1 << 7,
> +	XE_VGPU_OMIT_VF_EQ	= 1 << 8,
> +	XE_VGPU_OMIT_VF_PT	= 1 << 9,
> +	XE_VGPU_OMIT_VF_PRIO	= 1 << 10,
> +	XE_VGPU_OMIT_VF_GGTT	= 1 << 11,
> +	XE_VGPU_OMIT_VF_VRAM	= 1 << 12,
> +	XE_VGPU_OMIT_VF_CTXS	= 1 << 13,
> +	XE_VGPU_OMIT_VF_DBS	= 1 << 14,
> +	XE_VGPU_OMIT_OPTIONAL	= XE_VGPU_OMIT_PF_PRIO | XE_VGPU_OMIT_VF_PRIO |
> +				  XE_VGPU_OMIT_VF_DBS,
> +};
> +
> +/**
> + * enum xe_vgpu_profile_flaw - intentional defects of a generated profile
> + * @XE_VGPU_FLAW_DUP_NAME: emit the name KLV twice
> + * @XE_VGPU_FLAW_DUP_VF_EQ: emit the VF execution quantum twice
> + * @XE_VGPU_FLAW_UNKNOWN_KLV: add an unknown KLV at the end of the profile,
> + *                            which the driver is expected to ignore
> + * @XE_VGPU_FLAW_DEVID_MBZ: set reserved bits in the first device ID dword
> + * @XE_VGPU_FLAW_NAME_NO_NUL: don't add the terminating NUL after the name, so
> + *                            a name with 4 * N characters fits in N dwords
> + * @XE_VGPU_FLAW_DESC_NO_NUL: don't add the terminating NUL after the
> + *                            description, like for the name
> + */
> +enum xe_vgpu_profile_flaw {
> +	XE_VGPU_FLAW_DUP_NAME		= 1 << 0,
> +	XE_VGPU_FLAW_DUP_VF_EQ		= 1 << 1,
> +	XE_VGPU_FLAW_UNKNOWN_KLV	= 1 << 2,
> +	XE_VGPU_FLAW_DEVID_MBZ		= 1 << 3,
> +	XE_VGPU_FLAW_NAME_NO_NUL	= 1 << 4,
> +	XE_VGPU_FLAW_DESC_NO_NUL	= 1 << 5,
> +};
> +
> +/**
> + * struct xe_vgpu_profile_def - VGPU profile definition used to encode a blob
> + * @name: profile name
> + * @desc: optional profile description, NULL to omit
> + * @devids: PCI device IDs of the PF the profile is applicable to
> + * @num_devids: number of entries in @devids
> + * @num_vfs: number of VFs
> + * @pf: PF configuration (execution quantum, preemption timeout, priority)
> + * @vf: VF configuration
> + * @omit: bitmask of &enum xe_vgpu_omit with KLVs that are not emitted
> + *
> + * The execution quantum and the preemption timeout are in the units used by
> + * GuC KLVs (ms and us), zero means infinity. The @vf.ggtt_size is per tile,
> + * the @vf.vram_size is total, split evenly between tiles by the driver.
> + */
> +struct xe_vgpu_profile_def {
> +	const char *name;
> +	const char *desc;
> +	const uint16_t *devids;
> +	unsigned int num_devids;
> +	uint32_t num_vfs;
> +	struct {
> +		uint32_t eq;
> +		uint32_t pt;
> +		uint32_t priority;
> +	} pf;
> +	struct {
> +		uint32_t eq;
> +		uint32_t pt;
> +		uint32_t priority;
> +		uint64_t ggtt_size;
> +		uint64_t vram_size;
> +		uint32_t num_ctxs;
> +		uint32_t num_dbs;
> +	} vf;
> +	unsigned int omit;
> +};
> +
> +void xe_vgpu_blob_init(struct xe_vgpu_blob *blob);
> +void xe_vgpu_blob_fini(struct xe_vgpu_blob *blob);
> +size_t xe_vgpu_blob_size(const struct xe_vgpu_blob *blob);
> +
> +void xe_vgpu_blob_add_dwords(struct xe_vgpu_blob *blob, const uint32_t *dw, size_t len);
> +void xe_vgpu_blob_add_klv(struct xe_vgpu_blob *blob, uint16_t key,
> +			  const uint32_t *value, uint16_t len);
> +void xe_vgpu_blob_add_version(struct xe_vgpu_blob *blob, uint16_t major, uint16_t minor);
> +void xe_vgpu_blob_add_profile(struct xe_vgpu_blob *blob, const struct xe_vgpu_profile_def *def);
> +void xe_vgpu_blob_add_profile_flawed(struct xe_vgpu_blob *blob,
> +				     const struct xe_vgpu_profile_def *def,
> +				     unsigned int flaws);
> +
> +#endif /* __XE_SRIOV_VGPU_BLOB_H__ */
> -- 
> 2.53.0
> 

-- 
