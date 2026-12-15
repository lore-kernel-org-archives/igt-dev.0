Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111A3606A332
	for <igt-dev@archiver.kernel.org>; Tue, 15 Dec 2026 10:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MEe3dC1U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B5F9E10FD40;
	Tue, 15 Dec 2026 10:19:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0543A10E2D4
 for <igt-dev@lists.freedesktop.org>; Tue, 15 Dec 2026 10:16:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797329800; x=1828865800;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=++WSaaso7DXxgu+xKKk2be2m3fsNWqEhzEUiECx663k=;
 b=MEe3dC1Uwyaixr0sucSFf8nlaiSlU/0sr99hAIme/wsQKlbBTrzJ3mUG
 FSlCbXY790ppkMwRYbNfwsYZpjMxVk9KpIWSJ4rCnVDzagKX6s/Jnq7Ei
 GHYoFy6usb3hm6Kue7XagfZplqvj4Uryi4PxtqKM+eLNF8P1WP4nIS/1T
 h2jHeFXdIoOgjqToAkKVydx0+OwD0QXhJPHxmsojkEQhNKd6LOvGsXFBw
 aQdJ5tfzmPf5s+XP3yI+ue5vRheP/q2TptcXCiWa7oYA1KPyR6Dvz3VaU
 DNdqPJpjd/KGX1yL5H3Bfb/kcQwkgST3ijaZrKZg5aTnUsKDOQSflslNd g==;
X-CSE-ConnectionGUID: 2t4edJt3QGeVQsXgGcuj3g==
X-CSE-MsgGUID: pwunm5nuSiqKnstmsFgMMw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6280072"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6280072"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:16:08 -0800
X-CSE-ConnectionGUID: bPRF+9yBRNqJJj4AFqJWNg==
X-CSE-MsgGUID: K35uDj7rRuyEtT7otaCR/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16880486"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 02:16:07 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:16:06 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 02:16:06 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.15) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 02:16:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aVyczhfaRp1fJ+Rz1zvT8omDFvWxL/CON2tlwp2c3/gzBukOIkWIg8FG9X48dBHChxxk4bUKWPC1e2l3f3jjV6S/l9pvu8JSoLGydOI1rXHcQlVK4SDqjV0/DLObwYhv1AzoYvXHnxdDa82QrZpQP/DOPUAEdDlzVHEnPJSUZDNUz60Sp6O00jArsBhv1oFa0NllCwCybmNB3dSYfHHIY3oK1mLaOdiCXD//6gk5uinnv5yYTFbvtH9cxofBOZnsGV48Qy6xeLzypK8c0sjd1qo8NTU4Pfgh1ThOoMPHKtmZRaeN517vEfQ/wMvAzXHqTahnZZo3sgyxCzSSI7GYvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=++WSaaso7DXxgu+xKKk2be2m3fsNWqEhzEUiECx663k=;
 b=kEehpfXQkpaJSL8IcX7fS+rXfjOapuxT1rKqhkpJY9/4KL3RvtPpoyU12T848wg1ZltY1Yl9vUjHwXiJKLO/eVnnhUrbtk/TNQO59evrFwcaFwpWWVkO/oipS3X2lafNasXiVI2Vi/0MfeohxagJONXX3JiYq3CmGcrTF0xvQT5wfNog4vVJSZxbSTTrAZofREcDbe6NKDDt/WvouDXos7hCSm563jk/HPwT18MzAMlOZ42XzOeR0ISDj5j67/uUmcWoQZTBcO9wqlcay+/l28JjnvGyK0nNIad4bbFDNKxSvWQVXU2wXP0UYS2m6hKBIhOiDYrvvJFDjDIaDFPhUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10) by IA1PR11MB6145.namprd11.prod.outlook.com
 (2603:10b6:208:3ef::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 10:16:03 +0000
Received: from EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769]) by EAYPR11MB115281.namprd11.prod.outlook.com
 ([fe80::5eae:5253:53f8:c769%6]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 10:16:03 +0000
Date: Tue, 15 Dec 2026 10:15:53 +0000
From: Krzysztof Karas <krzysztof.karas@intel.com>
To: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <kamil.konieczny@linux.intel.com>,
 <krzysztof.niemiec@intel.com>, <tursulin@ursulin.net>
Subject: Re: [PATCH i-g-t v3 11/12] tools/gputop: drive the PMU backends from
 a table
Message-ID: <wvplyjzjjt5ueiogpfeeiokev23f2hmnxwjdaqumguwctu225u@pyh7tkdiyeiv>
"Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316"
References: <cover.1796734916.git.sebastian.brzezinka@intel.com>
 <d6ea23fd19745ac900f565c0b70a303cd9da02dd.1796734916.git.sebastian.brzezinka@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <d6ea23fd19745ac900f565c0b70a303cd9da02dd.1796734916.git.sebastian.brzezinka@intel.com>
X-ClientProxiedBy: DUZPR01CA0004.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c3::20) To EAYPR11MB115281.namprd11.prod.outlook.com
 (2603:10b6:303:2fa::10)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EAYPR11MB115281:EE_|IA1PR11MB6145:EE_
X-MS-Office365-Filtering-Correlation-Id: 57eea38b-34c3-4b2d-3b09-08df5a946c6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|6133799003|261009223027099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: OuftlFvBCD2enL9Q+fSFAvyIOL9hT1En8UfphOHMKpHkl7EAglZdTzxOwyXwLM0aBtwb98He4AKL0xYRgdkUUP3EIPXmKpxnDGjDLrFDygQ0DJWfThGIKhK8Km4YG7sXkXqcqxWPdjhW7UWXG9ZuQZoRbDmK3x1ecLrLBTXpycaR3mX6CbOtq3jkA7AxXFcwKChDI4TISIaUr4sN/5VDyKipJAipbIKeVTnfLpp2JDGv0tTMft9BP/AMjR65sZFFAuN2RG8FXQ0cN+GGVXANVDUYpozveSv+PN85uzyBqi0HeyIBaUvWE+WXNmrKcdADbqdnQhXx3zRsoPF+jKmYcGRa6LhqfiOqjfA9f1E3U2OCF83YRfFEid4HJwVRV+6wWpk6UbqcCqyHhMlIEBzlPaXARMwCvQtmYYCRKOIJtgkW3FlJqR7EtqLuQWqQBnKdlw6AjmB19GRXFcpRdz4+xl69jX3uXhQ9O7h+iqeo1rOnBWLJXyPXfvgGTysMznKvvZuSTFXauNwmIxTYQMIf2h1RF7tVKbtUEyHvfJkGee1Xxal74t4MkKfAhqvEm3ot3dkQ7MPT8a1hQnrN50K9d5GAcIq91eYUP9O5Q1BHUXE36mFleJcMVNEY5pusWl5VVNtYMg8UB4ZGA/WJGl50jUaNZoPHQUhiEMq0rsQ25Lo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:EAYPR11MB115281.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(6133799003)(261009223027099003)(261021121427099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?alNmWDlMdzFoQ1VXYVpCQmhQWmd4UTVQM20xTHk5MndEenpzMGgyMzVIWkFs?=
 =?utf-8?B?R0NZT25maTlhSzF5NFZZSWNnQWtKU2dSY3IzTnhNejNaS05QSU5pNzNoVllk?=
 =?utf-8?B?aS9FMFlxK2hvK2xwdVFxZFQ4Z1lpY3pObDVTMmVPblI5Nk1mMmtRaFY2ZVJN?=
 =?utf-8?B?NmJFRUNFV0pMOVJYeVQ2dHRyMEJMVXVRUTJGMVhBdm5uYm9rUytTdk5GT3h1?=
 =?utf-8?B?NytKZWxSbHp2SFlqNzh5a0tBZXFGZjdwbGo5SDZkWFVEV1Vwak83UnMvTzla?=
 =?utf-8?B?a3Q2Y3lyaHpFc0l0Q250TTVqWWVKZ0NnZm9BSXBpemM0US9JMjRlVjdkanBk?=
 =?utf-8?B?TTMvMFlPVjBKNVVScitodCtuYjEvbXlFa0wyR3gxL2x5c2FpL01QVU95OFNo?=
 =?utf-8?B?REl2UzlRM2g3YmNMMXZzRmQwalZsMDYxY2lLSm04cFBwWTdMaVY3SVJxTE9F?=
 =?utf-8?B?Q3R5RFlpZUlPaGF5dmhjU25YTm43emZKaWN4STVWQVk0N0VSa2VjMTA1RVBN?=
 =?utf-8?B?ZmxwY3JEUWFRVks5SlpHbVhXSkNoUHlQSVRob0FoT0tqUlB1V0xyeEhGY3dZ?=
 =?utf-8?B?dUpCTDBsbktYSWxKSHlrMHlLempaUVlyMnl1YU5SNFRraFFJUnJDU1lnMXpL?=
 =?utf-8?B?OFc1Njl2UFB5Rnhjd0VjdmUyUjEyRlpWeGF3Z3BON2E4TFZ6bmpFZzBreDgw?=
 =?utf-8?B?SW5DRmRMY1hNRXdTY1c2NlFOZ2dJZHZKcUdJNnBHUlVhQjdDdmdYOExST0lO?=
 =?utf-8?B?bHdyelRJMVZGalMxNUF1d2VvN2tXSE1ialdKckZSMzhoYW9uZE9HdWFVWFlR?=
 =?utf-8?B?QXFSNGJpNnllT3VEbFdkRWxmNGl4bzBLUWtVSzRKdEdrbTBvL21xSGpRR0pT?=
 =?utf-8?B?ayt0UjRtWTh2ZVcyRTFUWXhOOVh5eCtiOTRmbWEvSEM5TkMyNHdJcldMNkUv?=
 =?utf-8?B?QjJiemdvb0l6RHdsK2RBWUZab01UblZ4cnJHTlRRM0Nod3JDQTdXdVlMMmVu?=
 =?utf-8?B?NWpEQUJHTDZiU1hVNm5DZndDWmJoaEhOdzJxbFZ1aHFOWG1QSzl5QlhDUGxC?=
 =?utf-8?B?Y3lJS2wva3FYbUJnYkpnd3ZZb0RObkdqdUFKQXJTY0VkcnJzOFhhRUFzbEVp?=
 =?utf-8?B?NWFxQzZDUFUySGcrakJtdXJ5U3BadDErbVQ3SkZXNCtSTXM2ak82VGNyT3JU?=
 =?utf-8?B?U3FmUWdhTDh4Z2hRamxheHJWcmxPM1JFRFo0Wkp4WWhOS1JvOGRFUkcxNFhI?=
 =?utf-8?B?R2UxbjMrNmYzbkdEdUp5TmhXM2cxaEpBN0dwY2hLakZMcmZQSi9HaG9HR1pV?=
 =?utf-8?B?ZGtMUUNBRjgyVHRaZVBXYTd6TXovVis0clE5THJNaGk1eUU4elJzazZ0cGJw?=
 =?utf-8?B?ME1tWEhMZmNHQkhUZlRJbnR1Y3pzV1daZ1FCM3Y0YXFOM0NRSUptcVJFTkEw?=
 =?utf-8?B?dXFkVFFDRENOc01TL3R1R1owOEZZdWt0OVJlR3c4WUlwK2hiQjZlenZMYjJR?=
 =?utf-8?B?dkJqZzY2TkJBbWZUbjZ3VG51Ni83bFh0R3hvMkZ4c0xaTm1BK3RtTjB5NWxM?=
 =?utf-8?B?SGtmbW95ZEwvQVo0VHBMWVB2Z3dHYlJMbUkyUnVheWcvSGlqSld1MEZpT0lq?=
 =?utf-8?B?Skl4eXMrUjdCMlFKRmVUbjd4UkdReFljUldHRmM0a3cyZGoyVzFjMGduakV0?=
 =?utf-8?B?ZWxyZWpKR3lPUVhqRUNSNTlWbm1jV3VIcUJWYzZYZFd5UHA0N2VZZUxyTWZL?=
 =?utf-8?B?OGNFUWMrdDF1bU8rdHQ3dWxFZCtDVVJEOXVhclQxMUdCQktZU3ZROExCYzM5?=
 =?utf-8?B?c21xR21DTzdKSTNhS1JFWTNMQWRmQkR2N2swYlhCbFU3T1ZmMFZoZXRySmoy?=
 =?utf-8?B?OFBUZjZnS0xzbFNQem56UE1JVmEyUTVJdjZ6c0cyU21UZ2dsZzJXaXJ1MWt1?=
 =?utf-8?B?TVI4aTlhT3FDcTJITUp0TzVuOHpidTJSY3VrRW5DS29weTVpZmg5UVlSZlAz?=
 =?utf-8?B?K0Vic1NIUm5oanhWWlo0K2JaRHpYSi83cEpmWFR3eHdEMmZNVnplSTdBYXBz?=
 =?utf-8?B?ai9BZm1mNitCRm1DeVJydjlMOGVvb21la0lLU1JKdlVqcWU2UzcyRE9WTHc2?=
 =?utf-8?B?bUpZVlVEMlQ1UkdSYVI1dmJnN3V3N1VxTjJwU1d0L1ZjYmsxTmhybmRrb1lC?=
 =?utf-8?B?UjBOTng2b0xaU05rNlF1Q3k3Qy9vOXRrc1RGODAvaUx4em5SMFRQWWY3WUFU?=
 =?utf-8?B?cjhuaFVkVlczbExLU0NKVTk3L096Q0FpYTVYVURLT1ZpdWhCa3NYbGsvL2Jv?=
 =?utf-8?B?MndPMml5ZmJaUy9na2pyZmxMMFBtZFFKck8yUWtaMnk3SFNOTFJ1c2JHMGhV?=
 =?utf-8?Q?tJmIPlYKrNFZXjFQ=3D?=
X-Exchange-RoutingPolicyChecked: QtPewpencNwbv4QMDjOk8X3DHChP/pQ9cm9tO/QTJOG6XpY5IOHy4i7KxpYpDbdmrweefduXw/CAcYJFsrbsbxqHM4kTexAW9nfdJMI7BVbSP4I23LxoTfLDWf7KRceEguyBf39A4sOj+oo+r4dgGjG7mDQmf1ylz+Vp/gAaRa9qF0m/6/lQUYxCZSxV8c1GxclMQbswQkQNsnCWyFBaFKR1IOyUQ7b4gazXqxgUW2b8ugOEPtj6diLxrxLVdtQMowgosMSTTwgfPgIaBV8xjkcWhxqdlomnQEfsZKQWGr8E4Tvdi8tdedRD+dZj17VTH3rNvVUuxXBtZNAWIkH/Yg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 57eea38b-34c3-4b2d-3b09-08df5a946c6a
X-MS-Exchange-CrossTenant-AuthSource: EAYPR11MB115281.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 10:16:03.2470 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Qw4uunrJCepxc3l9bU/dNyoBExf0/aNCtowYYYJUY7Z4W0o9gqR0etBRvyYz4DZYPf5WZb8OnbPduwbFYGk1jE6jBtk6p6DvCzvSWfxeOwU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6145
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sebastian,

On 2026-12-08 at 14:08:35 +0100, Sebastian Brzezinka wrote:
> main() carried a copy of the init, seed, display and cleanup code for
> each of the i915 and xe backends. They differed only in the ops table,
> the device filter, the size of the per-device struct, and a peek at
> pmu_device_obj, which needs the backend's concrete type.
> 
> Add a pmu_active() device operation for the latter and describe the
> backends in a table that main() iterates. Supporting another driver
> then takes its device_operations and one table entry, without touching
> main(). No functional change.
> 
> Signed-off-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
> ---
>  tools/gputop.c             | 133 +++++++++++++++++++++++--------------
>  tools/gputop/i915_gputop.c |   7 ++
>  tools/gputop/i915_gputop.h |   1 +
>  tools/gputop/utils.h       |   3 +
>  tools/gputop/xe_gputop.c   |   7 ++
>  tools/gputop/xe_gputop.h   |   1 +
>  6 files changed, 101 insertions(+), 51 deletions(-)
> 
> diff --git a/tools/gputop.c b/tools/gputop.c
> index de7d50488..83e0b1afa 100644
> --- a/tools/gputop.c
> +++ b/tools/gputop.c
> @@ -590,6 +590,7 @@ static const struct device_operations i915_ops = {
>  	.gputop_init   = i915_gputop_init,
>  	.init_engines  = i915_populate_engines,
>  	.pmu_init      = i915_pmu_init,
> +	.pmu_active    = i915_pmu_active,
>  	.pmu_sample    = i915_pmu_sample,
>  	.print_engines = i915_print_engines,
>  	.clean_up      = i915_clean_up,
> @@ -599,19 +600,45 @@ static const struct device_operations xe_ops = {
>  	.gputop_init   = xe_gputop_init,
>  	.init_engines  = xe_populate_engines,
>  	.pmu_init      = xe_pmu_init,
> +	.pmu_active    = xe_pmu_active,
>  	.pmu_sample    = xe_pmu_sample,
>  	.print_engines = xe_print_engines,
>  	.clean_up      = xe_clean_up,
>  };
I do not think there are any asserts for whether these functions
exist before calling them.
If a new driver would be added here and would decide not to
implement any of these calls in its backed, then it would break
the app.

Rest of the code looks OK.
>  
> -static void pmu_devices_init(struct gputop_driver *drv,
> -			     const struct device_operations *ops,
> -			     const char *filter, size_t instance_size)
> +/*
> + * PMU engine monitoring backends. To support another driver, implement
> + * struct device_operations for it and add an entry here.
> + */
> +struct gputop_backend {
> +	const char *filter;
> +	const struct device_operations *ops;
> +	size_t instance_size;
> +	struct gputop_driver drv;
> +};
> +
> +static struct gputop_backend backends[] = {
> +	{
> +		.filter = "device:driver=i915,card=all",
> +		.ops = &i915_ops,
> +		.instance_size = sizeof(struct i915_gputop),
> +	},
> +	{
> +		.filter = "device:driver=xe,card=all",
> +		.ops = &xe_ops,
> +		.instance_size = sizeof(struct xe_gputop),
> +	},
> +};
> +
> +static void pmu_devices_init(struct gputop_backend *be)
>  {
> +	const struct device_operations *ops = be->ops;
> +	const size_t instance_size = be->instance_size;
> +	struct gputop_driver *drv = &be->drv;
>  	struct igt_device_card *cards;
>  	int n;
>  
> -	n = igt_device_card_match_all(filter, &cards);
> +	n = igt_device_card_match_all(be->filter, &cards);
>  	if (n <= 0)
>  		return;
>  
> @@ -657,13 +684,58 @@ static void pmu_devices_init(struct gputop_driver *drv,
>  	free(cards);
>  }
>  
> +/* Take an initial sample of every device with a usable PMU. */
> +static void pmu_sample_all(void)
> +{
> +	for (unsigned int b = 0; b < ARRAY_SIZE(backends); b++) {
> +		const struct device_operations *ops = backends[b].ops;
> +		void *inst = backends[b].drv.instances;
> +
> +		for (int di = 0; di < backends[b].drv.len; di++)
> +			if (ops->pmu_active(inst, di))
> +				ops->pmu_sample(inst, di);
> +	}
> +}
> +
> +/* Sample and display engine busyness of every device with a usable PMU. */
> +static int pmu_print_all(int lines, int con_w, int con_h)
> +{
> +	for (unsigned int b = 0; b < ARRAY_SIZE(backends); b++) {
> +		const struct device_operations *ops = backends[b].ops;
> +		void *inst = backends[b].drv.instances;
> +
> +		for (int di = 0; di < backends[b].drv.len && lines < con_h; di++) {
> +			if (!ops->pmu_active(inst, di))
> +				continue;
> +
> +			ops->pmu_sample(inst, di);
> +			lines = ops->print_engines(inst, di, lines,
> +						   con_w, con_h);
> +		}
> +	}
> +
> +	return lines;
> +}
> +
> +static void pmu_devices_cleanup(void)
> +{
> +	for (unsigned int b = 0; b < ARRAY_SIZE(backends); b++) {
> +		struct gputop_driver *drv = &backends[b].drv;
> +
> +		if (!drv->device_present)
> +			continue;
> +
> +		backends[b].ops->clean_up(drv->instances, drv->len);
> +		free(drv->instances);
> +	}
> +}
> +
>  int main(int argc, char **argv)
>  {
>  	struct gputop_args args;
>  	unsigned int period_us;
>  	struct igt_profiled_device *profiled_devices = NULL;
>  	struct igt_drm_clients *clients = NULL;
> -	struct gputop_driver i915_drv = {}, xe_drv = {};
>  	int con_w = 80, con_h = 50;
>  	int ret;
>  	long n;
> @@ -696,26 +768,11 @@ int main(int argc, char **argv)
>  	igt_drm_clients_scan(clients, NULL, NULL, 0, NULL, 0);
>  
>  	/* Discover and initialise PMU-based per-engine monitoring. */
> -	pmu_devices_init(&i915_drv, &i915_ops,
> -			 "device:driver=i915,card=all",
> -			 sizeof(struct i915_gputop));
> -	pmu_devices_init(&xe_drv, &xe_ops,
> -			 "device:driver=xe,card=all",
> -			 sizeof(struct xe_gputop));
> +	for (unsigned int b = 0; b < ARRAY_SIZE(backends); b++)
> +		pmu_devices_init(&backends[b]);
>  
>  	/* Seed initial PMU samples so the first display has valid deltas. */
> -	for (int di = 0; di < i915_drv.len; di++) {
> -		struct i915_gputop *s = (struct i915_gputop *)i915_drv.instances + di;
> -
> -		if (s->pmu_device_obj)
> -			i915_ops.pmu_sample(i915_drv.instances, di);
> -	}
> -	for (int di = 0; di < xe_drv.len; di++) {
> -		struct xe_gputop *s = (struct xe_gputop *)xe_drv.instances + di;
> -
> -		if (s->pmu_device_obj)
> -			xe_ops.pmu_sample(xe_drv.instances, di);
> -	}
> +	pmu_sample_all();
>  
>  	while ((n != 0) && !stop_top) {
>  		struct igt_drm_client *c, *prevc = NULL;
> @@ -728,26 +785,7 @@ int main(int argc, char **argv)
>  		clrscr();
>  
>  		/* Sample and display PMU engine busyness per device. */
> -		for (int di = 0; di < i915_drv.len && lines < con_h; di++) {
> -			struct i915_gputop *s =
> -				(struct i915_gputop *)i915_drv.instances + di;
> -
> -			if (!s->pmu_device_obj)
> -				continue;
> -			i915_ops.pmu_sample(i915_drv.instances, di);
> -			lines = i915_ops.print_engines(i915_drv.instances, di,
> -						       lines, con_w, con_h);
> -		}
> -		for (int di = 0; di < xe_drv.len && lines < con_h; di++) {
> -			struct xe_gputop *s =
> -				(struct xe_gputop *)xe_drv.instances + di;
> -
> -			if (!s->pmu_device_obj)
> -				continue;
> -			xe_ops.pmu_sample(xe_drv.instances, di);
> -			lines = xe_ops.print_engines(xe_drv.instances, di,
> -						     lines, con_w, con_h);
> -		}
> +		lines = pmu_print_all(lines, con_w, con_h);
>  
>  		if (!clients->num_clients) {
>  			const char *msg = " (No GPU clients yet. Start workload to see stats)";
> @@ -781,14 +819,7 @@ int main(int argc, char **argv)
>  
>  	igt_drm_clients_free(clients);
>  
> -	if (i915_drv.device_present) {
> -		i915_ops.clean_up(i915_drv.instances, i915_drv.len);
> -		free(i915_drv.instances);
> -	}
> -	if (xe_drv.device_present) {
> -		xe_ops.clean_up(xe_drv.instances, xe_drv.len);
> -		free(xe_drv.instances);
> -	}
> +	pmu_devices_cleanup();
>  
>  	if (profiled_devices != NULL) {
>  		igt_devices_configure_profiling(profiled_devices, false);
> diff --git a/tools/gputop/i915_gputop.c b/tools/gputop/i915_gputop.c
> index e44581294..41b995c54 100644
> --- a/tools/gputop/i915_gputop.c
> +++ b/tools/gputop/i915_gputop.c
> @@ -261,6 +261,13 @@ int i915_pmu_init(const void *obj, int index)
>  	return 0;
>  }
>  
> +bool i915_pmu_active(const void *obj, int index)
> +{
> +	const struct i915_gputop *ptr = ((const struct i915_gputop *)obj) + index;
> +
> +	return ptr->pmu_device_obj != NULL;
> +}
> +
>  void i915_pmu_sample(const void *obj, int index)
>  {
>  	struct i915_gputop *ptr = ((struct i915_gputop *)obj) + index;
> diff --git a/tools/gputop/i915_gputop.h b/tools/gputop/i915_gputop.h
> index add105eb7..44be90172 100644
> --- a/tools/gputop/i915_gputop.h
> +++ b/tools/gputop/i915_gputop.h
> @@ -37,6 +37,7 @@ struct i915_gputop {
>  void i915_gputop_init(void *ptr, int index, struct igt_device_card *card);
>  void *i915_populate_engines(const void *obj, int index);
>  int i915_pmu_init(const void *obj, int index);
> +bool i915_pmu_active(const void *obj, int index);
>  void i915_pmu_sample(const void *obj, int index);
>  int i915_print_engines(const void *obj, int index, int lines, int w, int h);
>  void i915_clean_up(void *obj, int len);
> diff --git a/tools/gputop/utils.h b/tools/gputop/utils.h
> index eb0a740f3..ef9f2f425 100644
> --- a/tools/gputop/utils.h
> +++ b/tools/gputop/utils.h
> @@ -38,6 +38,8 @@ struct gputop_driver {
>   * @gputop_init: Function to initialize GPUTOP object
>   * @init_engines: Function to initialize engines for the respective driver.
>   * @pmu_init: Function to initialize the PMU (Performance Monitoring Unit).
> + * @pmu_active: Function to tell whether the device has a usable PMU, i.e.
> + * it is safe to call @pmu_sample and @print_engines on it.
>   * @pmu_sample: Function to sample PMU data.
>   * @print_engines: Function to print engine business.
>   * @clean_up: Function to release resources.
> @@ -47,6 +49,7 @@ struct device_operations {
>  			    struct igt_device_card *card);
>  	void *(*init_engines)(const void *obj, int index);
>  	int (*pmu_init)(const void *obj, int index);
> +	bool (*pmu_active)(const void *obj, int index);
>  	void (*pmu_sample)(const void *obj, int index);
>  	int (*print_engines)(const void *obj, int index, int lines,
>  			     int w, int h);
> diff --git a/tools/gputop/xe_gputop.c b/tools/gputop/xe_gputop.c
> index fdd83f778..9b54cc949 100644
> --- a/tools/gputop/xe_gputop.c
> +++ b/tools/gputop/xe_gputop.c
> @@ -242,6 +242,13 @@ out:
>  	return engines;
>  }
>  
> +bool xe_pmu_active(const void *obj, int index)
> +{
> +	const struct xe_gputop *ptr = ((const struct xe_gputop *)obj) + index;
> +
> +	return ptr->pmu_device_obj != NULL;
> +}
> +
>  void xe_pmu_sample(const void *obj, int index)
>  {
>  	struct xe_gputop *ptr = ((struct xe_gputop *)obj) + index;
> diff --git a/tools/gputop/xe_gputop.h b/tools/gputop/xe_gputop.h
> index 3e8a41b26..4eef0e624 100644
> --- a/tools/gputop/xe_gputop.h
> +++ b/tools/gputop/xe_gputop.h
> @@ -39,6 +39,7 @@ struct xe_gputop {
>  void xe_gputop_init(void *ptr, int index, struct igt_device_card *card);
>  void *xe_populate_engines(const void *obj, int index);
>  int xe_pmu_init(const void *obj, int index);
> +bool xe_pmu_active(const void *obj, int index);
>  void xe_pmu_sample(const void *obj, int index);
>  int xe_print_engines(const void *obj, int index, int lines, int w, int h);
>  void xe_clean_up(void *obj, int len);
> -- 
> 2.56.1
> 

-- 
Best Regards,
Krzysztof
