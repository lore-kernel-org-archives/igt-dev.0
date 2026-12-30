Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2777606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ELciA611
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8ED7C10E0DC;
	Wed, 30 Dec 2026 10:45:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0319110E0DC
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 10:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798627472; x=1830163472;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=9EfKEjnYd9wohvKynQnOSbqIgQzNf7QJFRic5ifYE68=;
 b=ELciA611faS3F49BVJlmR7NH379pw0r0uQgd1Ik7HMnRrNR++g+4Crf+
 YUl/2JqaBfD0puki/yxqeP2uIzDMQcKsLoqn9aOq6R84MIklFRxIsBunk
 8X2OJD01zXlRxcLiLiH/n/pQ/tV6frsHWGUOaqriCYgUtMmIShrwMP/q8
 Yr4KqRyckuCVFW3tp5cGkQtEDlVRd+Bz1hwNbVu7aOp5/BWqmDe4AIDXf
 S7FTerKXA70X3nDFwYolHJOodhxNLforwLr/1lr/Nclnh5zp7BO/Nj0HC
 X6iHn8rpftsEFgi2p/HPvlZ/KRuCQKh6UMKEe9TG6gel+3uRX8KBM3st4 Q==;
X-CSE-ConnectionGUID: f0LLSEX1SeW+4JZ+miV3pw==
X-CSE-MsgGUID: JqFCE0a9TBa/A+HE6D4t7w==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7407537"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7407537"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:44:31 -0800
X-CSE-ConnectionGUID: 7vLmSo4yRrqJeJJuxQ3t/w==
X-CSE-MsgGUID: VVKzFpkUTSmTL5aaIwHstw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="17324531"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:44:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:44:30 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 02:44:30 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.24) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:44:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nf43wKVA4ecupal+hGYIGx+nu4uuUgEYY3b8t13sYuWTFsvNvg9H5ng/JeNWDfANIDF2EKg/p7xfOsrmGy7OQOfBqc+QB3s1bvrqiI0zJPsEvETg+JWMtjdGiClhTH640aLSj/BZkQrNLQ0t26srcU5gVSfg1gW0gR7hEAZ3D9ZCKwU6jBVthn5hNp8gTQqWSw4gSoEjaEy8x/nOELLnW1QaQJ/XvsdLsG4T1SWkS/tu7mYReUPY09tes+l4jB4pMga/pzH5HsPTYZFiwe46iz903Vr28JKF8UIZPj1JRUaTjvEMNbEXn2h5Yy27aKBWAIULOL+NoADPqAR0OjFSSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9EfKEjnYd9wohvKynQnOSbqIgQzNf7QJFRic5ifYE68=;
 b=j5aSkb3S3VnCArh9yvrABchQK0Ip8F3z1Iv71NOtwirKEdEV9a92/zMDGSFpz3mjKw1bmiUhlS3aQm095fGbQWiLLUDF1XPmYD7xDnHcRedej2N3lya9r9G6CmOZXtCzp9Xzyngs0Y5GLb7QvLDUkZLptixOpI72SPTI5s4yfg4zePyrQvDYFtvdHf7wWJkO+KvCluBdyVyH4RzJW7ufndg3f5sLmtfG8MAGZB+wBE1dZeLqbqZiLX+ZErXs90v4+0Voi6iXeSmXQUU0H1BpMM1saKK321GRZmM0cXHD37dKrbEgoacMuXiGMp+39CBs5Ivxp/GZMKIWrQiXvcLy/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH3PR11MB7721.namprd11.prod.outlook.com (2603:10b6:610:12b::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.9; Wed, 30 Dec
 2026 10:44:19 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 10:44:19 +0000
Date: Wed, 30 Dec 2026 11:44:13 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t v2 7/9] tests/intel/xe_sriov_vgpu_profiles: Add
 profile selection and lifecycle tests
Message-ID: <20261230104413.kcxofrjj3f6g3sas@intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
 <20261229161920.209569-8-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229161920.209569-8-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: TL2P290CA0023.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::12) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH3PR11MB7721:EE_
X-MS-Office365-Filtering-Correlation-Id: 05826a6e-cdef-46fb-64e8-08df6661db50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|261223233116899003|376014|23010399003|1800799024|5023799004|11063799006|4143699003|56012099006|261009223027099003|6133799003|18002099003|22082099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: rDQXzUFEz9WHtLM6cDN20+nB8bOY69zjvYD+cq+sesG6clKZEoAMxzFZW2dlFN6uoAo6O/F3yjQvIRUjIG4emXihAyLQGWJ9Tpymu7ljNlcPfFzRjvj/WFmpozNIOEGheJCmTZ99Ds7uQGOAgPo3Jg59A2mYpJPss5MPoek6KwZ91iPt9IOn/He3Rw3yxt2qsWUGLKbiiceMY2ismLK7S8DTeH02CbnMUmxtOpI3zLpcvhhUGJ/7/35LoVZP/gYKjuffe2tsFTxXcqooywA91pFO+1+L3u2u0eo1K4ZMNeXSm3gewliUwvuwFB7U5VIlv0tHrBKn4c1WQQlwihhbRSDhUgZIz3rt9Kmp+3hifwFeTukibzXcM6xpSt3c0l3uHdyqSZs2v6E/td5ACc54e+iNFmXt+cxdJzcRz0kbbGyrTSAJuWwFxiLYlogy33VxyQVLvl9/eu5TogM49kWnURMiUEw899kBk3Lc/1qfqdBvnrjRozVzFQrGnA/8P0AHY6f792fu34oPNmNEVjxem65e21pVlMSibiKcPgJd8TP3TiT2zKP+NC5UlHE59sPXGtdmljkJnMkiWm4v//aHEsY5VAdXZt3yaj6h0RQT730OnkFXJcFzuekwKC/n0XHAXyXOlXsx7HRqhoUGQHvXVdcyO1elaQd2wE2Homtddwg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(261223233116899003)(376014)(23010399003)(1800799024)(5023799004)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261022075727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dWxjZHZOQUxWTXcvWHM5WW9UNnlUZW5wODV1YitxSUx2RTY5MkJyMVNkTzFp?=
 =?utf-8?B?bnNzRkhaUG9OSHdEbEJTSXRHc0RFQjdlejJrUm1yNDNGOXJDM21YaXZBYkxm?=
 =?utf-8?B?THFWUkp4eWlHc25uT1BJYk9CQnplaWZOYjdqbFBIVlVmbmtocVhFS3JGRm9C?=
 =?utf-8?B?eHlTZVJ6OGxtc0tJY0ZJRllMbEQ0L2tRKzZKaGsxZWRUWmZPYUZvOXJ3UFE5?=
 =?utf-8?B?b0pEMGYvck82TkpkbDdEVmhYbnZpSHpFZEhYczR3SFlVdTVhajhSa3QxOXBh?=
 =?utf-8?B?S2E0SU1jRnZWdk1BZFdEL0xrRHFVek9xYm1hcFFVM2NDZm8yYnJIMkVCQ3Rv?=
 =?utf-8?B?NlZmUStpcElsSDdpdERET0w5NUV2a3JXRGovNDJjNkQxaTVBSGdYSzNHTno4?=
 =?utf-8?B?SGJnZ2VXUDBPeEFuczZ3YXpaVENkdlNWTDRXdzdKV294Q0htaWNoanBuYXBR?=
 =?utf-8?B?dEhGTnB2eGRCalptbVRpT2VzeTZIN1BJa3NOVW1EbmtOK09sd3hZbjluZkxk?=
 =?utf-8?B?Smh5bHNhV1d6d25zMzRxTVl4R2J2cUpjY2cvbkZRb1IzbXRSdjIvSGdxNnZq?=
 =?utf-8?B?TnFZNXU1OUNQdDZRUnBEYVRvV090ZWZIMHQrVE5CbFhMRS83SGhueDRHQkor?=
 =?utf-8?B?QmZ1TmhWSlIwZ3gyeGhzSTBqNG1scTd5NUZ5UC9PQjk2ZjZKODAwbXpwNUww?=
 =?utf-8?B?SytXN1Uwa0VXdCsxajlYc0w2OXBrM25zNXAvZmoxZ0diNUNpMlc3Y0E4a0JQ?=
 =?utf-8?B?eFVkcE11QWIrdzJaeFM5VDBlOTE4aU5PN1R6Z3N4L0NZUWJsbm5rdk1KTmRY?=
 =?utf-8?B?U1ZxNm5qdnNTTy9hSVhhZEMyVjliZUMwdjExQ3I3em0raUhHcVFVaHE0VVQ1?=
 =?utf-8?B?b2t2eEN3bjQwdHhWZ1lzRjd4bEt5TGJ3N2Jwc0tpYmtxdlNwU1JHT0p6MjMz?=
 =?utf-8?B?VzlrOElUdm5TNGJiYVRZYVlvY3FseDlpYmxJRVZkY3djSFNjRXY5NFBzM2pm?=
 =?utf-8?B?MUN3Z0UxK0tzTXlxV2RaOURVM2FpVnhPbU0xeUN0QWxFdjUvVlRmamZ3aGY0?=
 =?utf-8?B?Y05TQ0RqRUdxUTlFQStYeHBtSTVvUytiYlFyemk3VHd5NE02K1ZTTXpzRUpo?=
 =?utf-8?B?ejhPVTZpUThmM3UyaUFnczZob1puZDZ0ejFhNmMvUmNRZGJ3dVcyTktTcXk5?=
 =?utf-8?B?S2EwTEtiUndPd0g1ekFuL3lnUEZ5YVpuTnJmWk1pbjc0dVF0VC9mcDd2aDc0?=
 =?utf-8?B?YmNWTkc4QjNibmZZWVQrRkp0M2J2VGYvdGR0bEErRjlMZmt2bDV3dUtQODRu?=
 =?utf-8?B?cVVubTRiUCs4SDJDMGVPQ0xlM1A2WHYyVGdlZGJqaEZucjJsczZhQmVBbnFh?=
 =?utf-8?B?YkJMRkdnM3NMeEJnUXFiUkJkNHcyVjhtRHhvYnZlRDVNNTk4d2ZiYm9pMkxy?=
 =?utf-8?B?aDBOb0dybVdNTDJTK0xUa3JNWVcvUUpOK2p1Z0lFN0VCWURGaTcrdHNreWZ3?=
 =?utf-8?B?Tmp1MC9kZWhpSVBTdTRxZ2pjRWFoSy8xNGJFemRpL1ZSMEZGTWt0QWlRNFNS?=
 =?utf-8?B?cXVla3JGOFczV1MzYnhjWFlCUWJmWU40bnFtaGlGelYyaWhjN00wMDNzaHM4?=
 =?utf-8?B?V29EaDR1SmJ2dFQxQXVzRXA1N2VRTlFLR1NVYlVMZUI4VDJwa3htWStUc1Y5?=
 =?utf-8?B?Q0lZRDVHNkhrVkdEcTMrMmZSenZHSmpaTnhSZ1pLZ0VhaTJsSXcwVzZDMlQ2?=
 =?utf-8?B?cWU4cHpzZWQrWGdQSE5LbnhGdGJ1NjlVN3JSY2FyZGZoWXFMTkxSaUQ2TTdh?=
 =?utf-8?B?WDEvMjJKQ040Ym52ZUMxMUh0MW5TTVNOVUViSVlFZFNqQzIyM1BtL2lxRk11?=
 =?utf-8?B?OWtXaUZlaTRVeGRQTGx6MG15cFpKOWNXTWY2UUVMQVozTWk0ZGRVaDFHNmdZ?=
 =?utf-8?B?L09aNzlnSC9uc1RvK0Nlell5VjVSeVNtN2JNK2dEVXNoS3JhYlpwRzc0K1BJ?=
 =?utf-8?B?VkhLRGhlcVpZZzJoV3JpMDBXMDZwdUdEZXdOUklCZm8wbzB1NE5rczJTZ2Uv?=
 =?utf-8?B?M0VYbXRBbDNhTzgvMDZlSk12WEs3WjkvZWdPc0NYdGNDOHJZYTlldEtLRW5G?=
 =?utf-8?B?MnhPZUtuZ1lPUW1ybkJuNEZUQ0RISFUzQTZKSWhneEt2b0E3bFlnMWZ5OFNs?=
 =?utf-8?B?WmVkV0psOWVzamVRS1FGM0NwZGR6bkJVekorckNqOFdrQndwYzR5eExnc0hK?=
 =?utf-8?B?RTd1OGhBWEFBamNKTzdDN0M0bFViSDhjcGcwYi9MQVgxdTJkaVFOcTYvK1V0?=
 =?utf-8?B?a1dvNDJ5VWpKYmRIV1hPdGVBRW1ySWJwOE03ZURNOFlMK3N2UmpKVEJ1L2hs?=
 =?utf-8?Q?iCpAWramq70HRtVw=3D?=
X-Exchange-RoutingPolicyChecked: QPzjyRsse5WsgFHb4n5JdsURtjW771a0mfNSjBdl1Hj2pF7Fjd682xvyX5IpjUMIM9ERm4RZjMYNUspBRC/Zc6yU7+ljlSn43/lZ4kNPPx0Y7FTiMJZHn9sN8zGcWRCZJHb15j1/lIwu9YK1p7DGHFEFQOCX+X4X9Htra6/EzdqYZ5MLzbWdjxhjI5MEAZ0KH9DgUGzdl7gLjb4cXWMzjV/3lCBRWuQ6rfFkSGDGrezhpdPE2XIFKFOCRkY3iE2YX/hp6m/3sYAv17/7LG1wP9E6ajonMFxEFauI3EPaNFdiGeuzKhB2sJteEOp/mKJ7h6PChpOdHlvZoGfNDIzn5A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 05826a6e-cdef-46fb-64e8-08df6661db50
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:44:18.9710 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: O9nGTpnap6++NY0Y+b5BmRO7L+wH3OoNRK9O5CMfM225ycrpX7qbnHTCuKhADzV0obptAzp4GmXvydW7ACy7WCWoXzrPUed2gP+aFo8Bmx8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7721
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

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-29 17:19:17 +0100]:
> Add tests of the VGPU profile lifecycle and of the provisioning_mode
> attribute handling:
> 
>  - a profile in use can't be replaced or deleted, but can be extended,
>    also if the import was opened before the profile was selected
>  - switching directly between profiles, selecting the same profile
>    again, and selecting a profile over manually enabled VFs or in the
>    custom mode, where it releases the resources provisioned manually
>  - selecting unknown or malformed profile names is rejected without any
>    impact on the current configuration
>  - the auto mode and manual changes of the number of VFs are refused
>    while VFs are enabled using a profile
>  - the custom mode is accepted while VFs are enabled using a profile,
>    after which the profile is not in use and the VFs resources are kept
>    when the VFs are disabled
>  - repeated profile enable/disable cycles
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
> v2:
>   - Add profile-in-use-after-import-open and
>     custom-mode-while-profile-active (Piotr)
>   - Re-select the same profile in switch-profile (Piotr)
>   - Make select-from-custom-mode also check manual provisioning is released
>     (Piotr)
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 412 +++++++++++++++++++++++++++
>  1 file changed, 412 insertions(+)
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> index ab424c6ad..b2743b96a 100644
> --- a/tests/intel/xe_sriov_vgpu_profiles.c
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -39,6 +39,8 @@ IGT_TEST_DESCRIPTION("Xe tests for SR-IOV VGPU profiles");
>  
>  #define PROFILE_1VF	"igt_vgpu_1"
>  #define PROFILE_MULTI	"igt_vgpu_multi"
> +/* each cycle takes a few seconds, keep the whole test below 20s */
> +#define PROFILE_CYCLES	4
>  #define KEEP_PROFILE	"igt_vgpu_keep"
>  
>  static uint16_t pf_devid;
> @@ -1077,6 +1079,364 @@ static void profile_vf_probe(int pf)
>  	assert_profile_released(pf, &def);
>  }
>  
> +/*
> + * Import two different profiles, the second one for as many VFs as possible
> + * up to 2, so these tests also work if just 1 VF is available.
> + */
> +static void init_two_profiles(int pf, struct xe_vgpu_profile_def defs[2])
> +{
> +	unsigned int num_vfs = min(2u, igt_sriov_get_total_vfs(pf));
> +
> +	init_provision_def(pf, &defs[0], PROFILE_1VF, 1, false);
> +	init_provision_def(pf, &defs[1], PROFILE_MULTI, num_vfs, true);
> +	import_def(pf, defs, 2);
> +}
> +
> +/**
> + * SUBTEST: profile-in-use-protected
> + * Description: Verify that VGPU profile used by VFs can't be replaced or deleted
> + */
> +static void profile_in_use_protected(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
> +	const char * const more[] = { PROFILE_1VF, PROFILE_MULTI, "igt_more" };
> +	struct xe_vgpu_blob blob;
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* can't replace nor delete */
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_delete_all(pf), -EBUSY);
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, "igt_other", 1);
> +	igt_assert_eq(__xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true), -EBUSY);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* but adding new ones is fine */
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	add_simple_profile(&blob, "igt_more", 1);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, false);
> +	xe_vgpu_blob_fini(&blob);
> +	assert_profiles(pf, more, ARRAY_SIZE(more));
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* once VFs are gone, the profiles are free to go */
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +	xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +	assert_profiles(pf, NULL, 0);
> +}
> +
> +/**
> + * SUBTEST: profile-in-use-after-import-open
> + * Description: Verify that VGPU profiles are not replaced nor deleted by the
> + *		import that was opened when no profile was in use, if one is
> + *		selected before the import is closed
> + */
> +static void profile_in_use_after_import_open(int pf)
> +{
> +	const char * const names[] = { PROFILE_1VF, PROFILE_MULTI };
> +	struct xe_vgpu_profile_def defs[2];
> +	int fd, ret, err;
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	/* nothing is in use yet, so the driver accepts the file opened to replace profiles */
> +	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, true);
> +	igt_assert_fd(fd);
> +
> +	/* the profile is used by the time it is closed, which would delete all profiles */
> +	ret = __xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +	err = __xe_sriov_pf_vgpu_profiles_import_close(fd);
> +	igt_assert_eq(ret, 0);
> +	igt_assert_eq(err, -EBUSY);
> +
> +	assert_profiles(pf, names, ARRAY_SIZE(names));
> +	assert_profile_applied(pf, &defs[0]);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[0]);
> +}
> +
> +/**
> + * SUBTEST: switch-profile
> + * Description: Verify that VFs can be reconfigured by selecting another VGPU
> + *		profile, including the one that is already selected
> + */
> +static void switch_profile(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* VFs not assigned, so they are disabled and reconfigured */
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +	assert_profile_applied(pf, &defs[0]);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* the same profile again goes through the whole reconfiguration */
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +}
> +
> +/**
> + * SUBTEST: select-over-manual-vfs
> + * Description: Verify that VGPU profile can be selected over manually enabled VFs
> + */
> +static void select_over_manual_vfs(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	igt_sriov_enable_vfs(pf, defs[1].num_vfs);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +	assert_profile_applied(pf, &defs[0]);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[0]);
> +}
> +
> +/**
> + * SUBTEST: select-from-custom-mode
> + * Description: Verify that VGPU profile can be selected in the custom mode,
> + *		and that it releases the resources provisioned manually
> + */
> +static void select_from_custom_mode(int pf)
> +{
> +	const char *attr = xe_sriov_shared_res_attr_name(XE_SRIOV_SHARED_RES_CONTEXTS, 1);
> +	struct xe_vgpu_profile_def defs[2];
> +	unsigned int last_vf = igt_sriov_get_total_vfs(pf);
> +	unsigned int gt;
> +	uint32_t ctxs;
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_CUSTOM);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_CUSTOM);
> +
> +	/*
> +	 * Provision the last VF, which is not covered by the profile, if possible.
> +	 * Read the quota directly, as the helpers expect that only enabled VFs are provisioned.
> +	 */
> +	xe_for_each_gt(pf, gt) {
> +		igt_assert_eq(__xe_sriov_pf_debugfs_set_u32(pf, last_vf, gt, attr, 64), 0);
> +		igt_assert_eq(__xe_sriov_pf_debugfs_get_u32(pf, last_vf, gt, attr, &ctxs), 0);
> +		igt_assert_eq(ctxs, 64);
> +	}

nit: xe_sriov_pf_{set,get}_shared_res_attr() could replace the attr name and
the raw debugfs helpers.

> +
> +	/* the helpers used to check the profile would notice leftovers in other VFs */
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +	if (last_vf > defs[1].num_vfs)
> +		xe_for_each_gt(pf, gt) {
> +			igt_assert_eq(__xe_sriov_pf_debugfs_get_u32(pf, last_vf, gt, attr, &ctxs),
> +				      0);
> +			igt_assert_eq(ctxs, 0);
> +		}
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +}

I think with 2 VFs, likely the most common case, PROFILE_MULTI covers the
last VF, so the profile just overwrites its manual provisioning and the check
that it's released is skipped. Using PROFILE_1VF would run it whenever
total_vfs >= 2.



> +
> +/**
> + * SUBTEST: select-unknown-profile
> + * Description: Verify that selecting unknown profile is rejected, and that it
> + *		doesn't change the current configuration
> + */
> +static void select_unknown_profile(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	/* nothing enabled yet */
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, "igt_unknown"), -EINVAL);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +
> +	/* and the working configuration is not disturbed */
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, "igt_unknown"), -EINVAL);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	igt_sriov_disable_vfs(pf);
> +}
> +
> +/**
> + * SUBTEST: select-invalid-mode-names
> + * Description: Verify that invalid provisioning mode names are rejected
> + */
> +static void select_invalid_mode_names(int pf)
> +{
> +	static const char * const invalid[] = {
> +		"\n",
> +		"igt_unknown",
> +		"IGT_VGPU_1",		/* names are case sensitive */
> +		PROFILE_1VF " ",
> +		PROFILE_1VF "\n" PROFILE_MULTI,
> +		"A234567890123456",	/* 16 characters */
> +		"AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",
> +		"profile",
> +		"-",
> +	};

nit: maybe add "" too, the driver rejects it explicitly.



> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	for (unsigned int i = 0; i < ARRAY_SIZE(invalid); i++) {
> +		igt_debug("mode name: '%s'\n", invalid[i]);
> +		igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, invalid[i]), -EINVAL);
> +		assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +		igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +	}
> +
> +	/* a name followed by a newline is fine, as echo adds it */
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF "\n"), 0);
> +	assert_profile_applied(pf, &defs[0]);
> +	igt_sriov_disable_vfs(pf);
> +}
> +
> +/**
> + * SUBTEST: auto-mode-refused-while-profile-active
> + * Description: Verify that VGPU profile can't be dropped by switching to the
> + *		auto mode while VFs are enabled
> + */
> +static void auto_mode_refused_while_profile_active(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO), -EBUSY);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +}
> +
> +/**
> + * SUBTEST: custom-mode-while-profile-active
> + * Description: Verify that the custom mode can be selected while VFs are
> + *		enabled using VGPU profile, that the profile is then not in use,
> + *		and that VFs resources are kept when VFs are disabled
> + */
> +static void custom_mode_while_profile_active(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +	struct xe_sriov_provisioned_range *ranges;
> +	enum xe_sriov_shared_res res;
> +	unsigned int gt;
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	/* unlike the auto mode, the custom mode is allowed while VFs are enabled */
> +	xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_CUSTOM);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_CUSTOM);
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), defs[1].num_vfs);
> +
> +	/* the profile is not in use anymore, so profiles can be deleted */
> +	xe_sriov_pf_vgpu_profiles_delete_all(pf);
> +	assert_profiles(pf, NULL, 0);
> +
> +	/* VFs resources are not released in the custom mode ... */
> +	igt_sriov_disable_vfs(pf);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_CUSTOM);
> +	xe_for_each_gt(pf, gt)
> +		xe_sriov_for_each_provisionable_shared_res(res, pf, gt)
> +			igt_assert_eq(xe_sriov_pf_debugfs_read_check_ranges(pf, res, gt, &ranges,
> +									    defs[1].num_vfs), 0);
> 
On success xe_sriov_pf_debugfs_read_check_ranges() returns the allocated
ranges, which the caller should free, but they are never freed here. Below,
with 0 expected VFs, nothing is allocated on success, so that one is fine.

With the leak and the custom mode test fixed:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
+
> +	/* ... but they are, when back to the auto mode */
> +	xe_sriov_pf_provisioning_mode_set(pf, XE_SRIOV_PF_MODE_AUTO);
> +	xe_for_each_gt(pf, gt)
> +		xe_sriov_for_each_provisionable_shared_res(res, pf, gt)
> +			igt_assert_eq(xe_sriov_pf_debugfs_read_check_ranges(pf, res, gt, &ranges,
> +									    0), 0);
> +}
> +
> +/**
> + * SUBTEST: numvfs-change-refused-while-profile-active
> + * Description: Verify that the number of VFs can't be changed manually while
> + *		VFs are enabled using VGPU profile
> + */
> +static void numvfs_change_refused_while_profile_active(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +	int sysfs, ret;
> +
> +	/* changing the number of VFs to a different one needs at least 2 VFs */
> +	igt_require(igt_sriov_get_total_vfs(pf) >= 2);
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +
> +	sysfs = igt_sysfs_open(pf);
> +	igt_assert_fd(sysfs);
> +	ret = igt_sysfs_printf(sysfs, "device/sriov_numvfs", "%u", 1);
> +	close(sysfs);
> +	igt_assert_eq(ret, -EBUSY);
> +	assert_profile_applied(pf, &defs[1]);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &defs[1]);
> +}
> +
> +/**
> + * SUBTEST: profile-enable-disable-cycles
> + * Description: Verify that VGPU profile can be repeatedly enabled and disabled
> + */
> +static void profile_enable_disable_cycles(int pf)
> +{
> +	struct xe_vgpu_profile_def defs[2];
> +
> +	reset_state(pf);
> +	init_two_profiles(pf, defs);
> +
> +	for (unsigned int i = 0; i < PROFILE_CYCLES; i++) {
> +		xe_sriov_pf_provisioning_mode_set(pf, PROFILE_MULTI);
> +		assert_profile_applied(pf, &defs[1]);
> +		igt_sriov_disable_vfs(pf);
> +		assert_profile_released(pf, &defs[1]);
> +
> +		xe_sriov_pf_provisioning_mode_set(pf, PROFILE_1VF);
> +		assert_profile_applied(pf, &defs[0]);
> +		igt_sriov_disable_vfs(pf);
> +		assert_profile_released(pf, &defs[0]);
> +	}
> +}
> +
>  static bool extended_scope;
>  
>  static int opts_handler(int opt, int opt_index, void *data)
> @@ -1230,6 +1590,58 @@ int igt_main_args("", long_opts, help_str, opts_handler, NULL)
>  	igt_subtest("provision-profile-vf-probe")
>  		profile_vf_probe(pf);
>  
> +	igt_describe("Verify that VGPU profile used by VFs can't be replaced or deleted");
> +	igt_subtest("profile-in-use-protected")
> +		profile_in_use_protected(pf);
> +
> +	igt_describe("Verify that VGPU profiles are not replaced nor deleted by the import opened "
> +		     "when no profile was in use, if one is selected before it is closed");
> +	igt_subtest("profile-in-use-after-import-open")
> +		profile_in_use_after_import_open(pf);
> +
> +	igt_describe("Verify that VFs can be reconfigured by selecting another VGPU profile, "
> +		     "including the one that is already selected");
> +	igt_subtest("switch-profile")
> +		switch_profile(pf);
> +
> +	igt_describe("Verify that VGPU profile can be selected over manually enabled VFs");
> +	igt_subtest("select-over-manual-vfs")
> +		select_over_manual_vfs(pf);
> +
> +	igt_describe("Verify that VGPU profile can be selected in the custom mode, and that it "
> +		     "releases the resources provisioned manually");
> +	igt_subtest("select-from-custom-mode")
> +		select_from_custom_mode(pf);
> +
> +	igt_describe("Verify that selecting unknown profile is rejected, and that it doesn't change "
> +		     "the current configuration");
> +	igt_subtest("select-unknown-profile")
> +		select_unknown_profile(pf);
> +
> +	igt_describe("Verify that invalid provisioning mode names are rejected");
> +	igt_subtest("select-invalid-mode-names")
> +		select_invalid_mode_names(pf);
> +
> +	igt_describe("Verify that VGPU profile can't be dropped by switching to the auto mode while "
> +		     "VFs are enabled");
> +	igt_subtest("auto-mode-refused-while-profile-active")
> +		auto_mode_refused_while_profile_active(pf);
> +
> +	igt_describe("Verify that the custom mode can be selected while VFs are enabled using VGPU "
> +		     "profile, that the profile is then not in use, and that VFs resources are kept "
> +		     "when VFs are disabled");
> +	igt_subtest("custom-mode-while-profile-active")
> +		custom_mode_while_profile_active(pf);
> +
> +	igt_describe("Verify that the number of VFs can't be changed manually while VFs are enabled "
> +		     "using VGPU profile");
> +	igt_subtest("numvfs-change-refused-while-profile-active")
> +		numvfs_change_refused_while_profile_active(pf);
> +
> +	igt_describe("Verify that VGPU profile can be repeatedly enabled and disabled");
> +	igt_subtest("profile-enable-disable-cycles")
> +		profile_enable_disable_cycles(pf);
> +
>  	igt_fixture() {
>  		restore_defaults(pf);
>  		if (autoprobe)
> -- 
> 2.53.0
> 

-- 
