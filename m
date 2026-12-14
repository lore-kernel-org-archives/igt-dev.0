Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1608606A31D
	for <igt-dev@archiver.kernel.org>; Mon, 14 Dec 2026 06:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bdDeBHwj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5756710E080;
	Mon, 14 Dec 2026 06:16:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 346BD10E0A8
 for <igt-dev@lists.freedesktop.org>; Mon, 14 Dec 2026 06:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797228938; x=1828764938;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=+pmX8OeUTogoWqbbtcFQxAI3YDqaFAHCiqXbwvNfAjA=;
 b=bdDeBHwjAl+2KkjTIAJg/jdoCUmj43+p0b3IDuhjtqg77NXjGK9EOLVu
 5iTd5BK6HeH9kLSkw0BDJYwIf4Ls/+WDTANiQn4/IF7DG2u6sVDYMx3U9
 bfaCG6QkvMkI9nUcXKp0O8VdoHs3ioytIorvVMI6mnnjiq0E9Jv26LLfI
 0gdtC17m2w4CMDn0iN4RVeZCxNLY0Y/8PPzpXxN4s1bALhr7PksYAx1pm
 sQGbG2Wr9ukl6Lv55jqvMTVyH8mO569KMcRix3TROqQFQFNnkB/HqPpTU
 icV37gpUKnfCXIXI7gcQ8vodzflFlyb9hVTXKwZj5xZ3d8mnWIUmsUG8D g==;
X-CSE-ConnectionGUID: oSj7K5lYRqe8ozvaXX3w+g==
X-CSE-MsgGUID: dHgvFOSdSmKRIK9rIN/1TQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6113842"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6113842"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:15:37 -0800
X-CSE-ConnectionGUID: iifjp5WXQ8qWV95ywprZGQ==
X-CSE-MsgGUID: di1+tl7qRiKSj1wkBxML5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16314454"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 13 Dec 2026 22:15:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 13 Dec 2026 22:15:36 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 13 Dec 2026 22:15:36 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.5) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 13 Dec 2026 22:15:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Hh5Du2MDZBLmo6dnavKMcG7bRrZ5qxVOxLv9YECcSZ9bj4SpJmMRmBsXp0joRLu/sHhsKsQhqpiD7K4KpJWMbtHOblvU9gUPp5Fk76hUxwdyhWkSs2Ab1xaNrgElwDG+ZT3iqjq4pm631tOBpLFaGPhjX6H7itfqInHTOJaqoAUOrU33VO46dsByTAmiPALWca72ER+22hYR8BvJloCUwq858yPjJzMi7RPJvEid2DSvX0AUcejfbBFOHajO/DIne5jySbGy+VdTLj9XLYsmZHDTeVxXQ8FMKD7euI2Anbu6gkXx7+vXP/bfeP44mcsCi3YZgf/X3RrTNx1x3RH9zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+pmX8OeUTogoWqbbtcFQxAI3YDqaFAHCiqXbwvNfAjA=;
 b=UCKVwPN1CCXK2qhGccz6MYw8IecpPMeXdZOaJdIuWAuXhKXQBlC8nMNfZDcZI4LBUe08rxmnh9/YJ1KNK1Wue3Zf5OqfFN6UKHecI3EGSHmq9ITG1gdATPmgE8DU8V/tXM0qMXkxz3CC+n99gPa83hMLk64Rz3k3xNSpys4UH0eXknDYdPsj0bVd7fzmz158htSPubOLIog4nBQwBnz/0QuXL60Dtr9iANJgUNZTnnKLN8LaJgALyGUHaB/7ErcGzN54SMdUt1eAr2yv+fzY3kZnK8aHQC/JsRSr/FYaMwNcfavRrwVxZB/eK+FK0XQLWBXvPFCp4djDZKwvG4db4Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9205.namprd11.prod.outlook.com (2603:10b6:208:573::7)
 by IA3PR11MB179642.namprd11.prod.outlook.com (2603:10b6:208:61f::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 06:15:29 +0000
Received: from IA3PR11MB9205.namprd11.prod.outlook.com
 ([fe80::7a6a:5bf7:f1d9:dbe]) by IA3PR11MB9205.namprd11.prod.outlook.com
 ([fe80::7a6a:5bf7:f1d9:dbe%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 06:15:29 +0000
Message-ID: <1f574ca6-e95b-4584-8e7d-0f1705412ca1@intel.com>
Date: Mon, 14 Dec 2026 11:45:22 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 6/8] tests/intel/xe_oa: Check that blocked OA stream
 waiters are woken up on unbind
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
 <igt-dev@lists.freedesktop.org>
References: <20261210231855.363995-10-umesh.nerlige.ramappa@intel.com>
 <20261210231855.363995-16-umesh.nerlige.ramappa@intel.com>
Content-Language: en-US
From: Shekhar Chauhan <shekhar.chauhan@intel.com>
In-Reply-To: <20261210231855.363995-16-umesh.nerlige.ramappa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0313.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::17) To IA3PR11MB9205.namprd11.prod.outlook.com
 (2603:10b6:208:573::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9205:EE_|IA3PR11MB179642:EE_
X-MS-Office365-Filtering-Correlation-Id: bdc1c692-420f-48e8-3a3a-08df59a9a6e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261022075727099003|261102123227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261022113327099003|261026140227099003|261026121527099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: SwD+YupTjg1p9reVE7VahtBtkrWpccB8X3Yxrk/8ejIdavMzuicDCfpQ9aaoDEposJgzHLnr9IFCGWp2cTwVyORozSyS6bvPtIJzIFzSI+gabZi8yKQX2pLcMMmUjY3cPC7B5Q8/V2zrTnZpMLqfammdnTYFwAnq/MYm0n8sHSAwfzACWPKn8P3QYGBs7CO7Mom9dEUkllDIJTgVGBek3pf91+j3eSU8yqEdHyhyOmxXPI1uOOMAtL/ALqx4K/6AlJp9EZn+UPLU8WYNvJkn29EH4PUUN6KYVWi96KwqoZUsZeZxFUeEYACF/7GEMmcuMj9q29u8zTLzl729c8u+klR2SIK3H/b3RyFitGggt4XLdHumcZ0DToIiFmbVO3LRc0Pv5NNL7RXz/O5/uLcB61tqMmaLjJglLsIXSNLXwMK7aNDLVYNWNkB+84q8/lh5zfXEDYoSXZ3qsDhmCVgnb93LjkREyy5PRLWWBeUVxAhWzTulGDMyuZzsEeUZ45W7jGkuxHw1xvB5JTfPVqDTfHVLZikpUxbKHu/v0XDgdHerK5nggOYTT+pDSayMhHEaRJk6U2+0gR7Nu7OO5XvjwfWaBtZk+zhs+pNgRHo0QFTIgeXLQEtutfaITGaWG/KDWLYEN8iN6rNt4LdhiPmaUQ52HMS/9WytIEMT/d+K2cI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9205.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022113327099003)(261026140227099003)(261026121527099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QU5XL2gwWlBBVFlIUjNYbHdjZUdjSTAvdFM1dC9IS1hIdDJXQWM1R2cwejNY?=
 =?utf-8?B?VlA2Z0gzblJyQ0Q0WnlwOHI5U2M5TDVVYVBTMmdTWTFRSUJ5UEZ4aWErby9z?=
 =?utf-8?B?K2x5OUxvUEdUVmVRVC9SODIrRHpjc01UbjU3YlBCTDFndHl6ZGJMbEdHQWVU?=
 =?utf-8?B?bmtqNDIrSTZPZk4vNnpDK0lOajhkdjB5Z3FUK2krbytmdWIyWHVmS0YzYUNh?=
 =?utf-8?B?YXJlVTZkcHFYTEd3WGh2clU1N2ZvNGVEaDNWOSs3MkZObzE0UGxaalBHRExU?=
 =?utf-8?B?OE0ydGxTV3N3SEdmME1rSmVKbjdhQjIya3FybWdGS3VUcElWQ2xhOHdqS1lh?=
 =?utf-8?B?VUtsOGFqK3J6WUt6VU5iakdFUnR0TVNJTjJTbytKdTF5VmhZYUJweU9xUyt3?=
 =?utf-8?B?QWF2SXRiWnNBdDI3V2Q2M0FVN0IzZDdvZWxaU3FLazN5SE4zQmpyT1M4TWQw?=
 =?utf-8?B?VUJKWFVJaHZVMUJDMk9qYk1kRTdsLzNyaTc1U2ZoTDJ1WnpMZlhyNmRXSGNB?=
 =?utf-8?B?M252bVFTSXRCMHdYUXBjM3NhbG50R3VTdGVVWTNZbmhwUFJxRUZ4b0hObEZS?=
 =?utf-8?B?dExxVk1ucUo2M1VHYk9ZNzN2SlV5d2U1NzJpUjBKeEgxM2p0YXNPekd6TCto?=
 =?utf-8?B?SFVIeHNLQTJuMkd2SXBHY3pYM2hHSCtNMldhRlJCdys0NG1FWnlISTlXR0Iw?=
 =?utf-8?B?S3hQOWUwWmVGY1BEbmtXY2hpU0kzSjg4Nlo2U3ZZdmtEdEpHVkp3SjJ0Ujcr?=
 =?utf-8?B?MDZMQ2pQRHdlVEpFK282N3NucmYrelU0ck14b2VMWSt3SG1OTDkyb1BYdUs5?=
 =?utf-8?B?TE1zbTIwbytjcjloR2hBWEhGeWZ2eENXTVhMck1TSDYvL3g0VGhMWlYwcHc3?=
 =?utf-8?B?WlRoaTRvVnl2UnpGZFBCVEkyKzJseWxTNEtVMmdyK01POG5Xdjg4VXdyRU96?=
 =?utf-8?B?MFphemxWL3M0WnZXWnhZZlh1QjRRQ25rUW1sdW5DRE5zbzlPbGp1aEdHRGE0?=
 =?utf-8?B?NmFNVWt2NXRlTmtsNnFZZFVHODd1aldNS3RZbWExUmdJQ1ZoN3MxU2JDeE0z?=
 =?utf-8?B?Q1h4MHdDeUs4N0lhZTJlSFgrNmZwRlpWSm1HNUxRbjdaK2VFWG1yNlNDSjFY?=
 =?utf-8?B?VXZnTUsvRFJ6R2pCdEVHQTZTZVgrSTFlbWJaLzNDTFpWYTBqajFjc25xa2tO?=
 =?utf-8?B?UlNaK0FVTTgvbThEMGl5QmQwS2xYdFVmbUVTcmsydVdQQ2JJMTBvVWpsZURq?=
 =?utf-8?B?Y1NXc3IrU1RoVG5mS2FENXp1ck9mVlZMajFreEVadFJ1SUtQMWNTQi9Va25S?=
 =?utf-8?B?aitQNVFGa3I1T2hQTUJwU2c5RklCVkowVWFpaUxHT01Ecm1ieEJ2SUZEdUsv?=
 =?utf-8?B?RFdpOUJyN1RWTzQ2bG4vYTkvalZiNVVzL3RWaFl1SXlnWW0zUjdaTHFIQlpR?=
 =?utf-8?B?alRrRUcwMWtadnFIem5FQXpHL2h1VE01aUQ3NkJUTGlSSTVOSkNuLy8vV1BS?=
 =?utf-8?B?K0NBejlOU0ZGaHBIM3JEZ1FpalJOT2JuNit5RGozcEI3RnVQUUZONVMvOWVk?=
 =?utf-8?B?NkNmalk4SzdZTnd0clVsVFhEV21tZ2xCa2tDVVkydW1sRjJVRy9mSklTcExN?=
 =?utf-8?B?TjhnSHQ0cWRiaU1wUTN5S0Q1Ri9DaVhPQlhNRWQzZHZjeElBbGhObEhKTmJH?=
 =?utf-8?B?QXIxMWZEb3FuUC9odklYSWhUNGtHdm9BUE1sVC9BMlpTNUlQbldQR1M5eEZX?=
 =?utf-8?B?TGZFZGNqbUdEWTJ3eXkwSC85UnBEQ251Y2xqWFQ3Vjg0YklnVVFxVGxIMzJz?=
 =?utf-8?B?eW1Fb3h3d1hONlJQMDlHb3RLVy9zVXBoT0hIYkRyOFEyV3VuZGpEaGlhUWtV?=
 =?utf-8?B?MytCSG1RWGhWdzBpNjMyaUdJSnpuZ0VVWUhIVUZqeHl6MHhwY0Z6RTJMNEdI?=
 =?utf-8?B?aGd2L1paaWJBYi9MNnJ5RkQvblFvWXVaV3o0UlY5WGJueHEwbjB6SGRhbWNN?=
 =?utf-8?B?blY4SkhzdFZmZU1mNjNuY2VjelB4UU9ndEZOeVVsOXAyRlVRdldKTGNBcDZl?=
 =?utf-8?B?d0FjcittRkhFOUo4Z2gwYmhRaW51d0R4dkJUTUlodjVpVjFRNlFjSm9OZlU3?=
 =?utf-8?B?REdoRWVCd3lBb3RjODVrTTMvTGdsc3BCZkJTMG5kdjF1QkkxS1k1KzJmejNw?=
 =?utf-8?B?SVhreFNtNjljTTl2RVVkbWNpZHV1azFsZExpY3RYRVVLdFJ5VC9QQXJPekhJ?=
 =?utf-8?B?cEwxejluQnpBN096ZElVdkFNQllOY0hJSURITTdjTEZzdm1TUnJSNzFVMjlP?=
 =?utf-8?B?STNacnFqRWpXT2ZiZVNUMDd4THpEditBSGwvclM3RSt0WGFzbUYvdz09?=
X-Exchange-RoutingPolicyChecked: nlPgWLzhwG1XUTH2Zmp8sVJPsW/9H6+ianuzdLmC65tPJ0pbIv4hNCuJPZQ0rAlIlR8p+WooBWtG3ghw1hAF51vhjbADAsSUUlZ+/sdBhlP4QxSF3CmLPHx/Y8bd52yDuWbtxEEuHNlg0Os07MB8bGUXhQJzXDJcm7O8KSIwuDHDN7DJ+hgFS30tEvwRBL/3Wp7hP6eHdhUcPZydnHp7imOyo9iz6aejL4kkUp1QaZBRb2Ltn9R7kREnakwXOOoYJ13M2kPdnE9v6cbCLPVYrQBuiQHRCYmw1JCY5ZKXz/4y01tXgfQlv+EfloaIVRfw3veV8VWg3+44tlgxkJJaFQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: bdc1c692-420f-48e8-3a3a-08df59a9a6e7
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9205.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 06:15:29.5463 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EnyC6d6ETRNvAMXJFP4ISHlxhaDu4Gil9hgIB/PEoNMcdVJK9+L4HGEidKrxGVSGDcxDb1lmya7KIwheh9bNoOCLEwLn/FzlEcqsBAOpPZk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB179642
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/11/2026 4:49, Umesh Nerlige Ramappa wrote:
> Add a variant that opens the stream disabled. A disabled stream
> produces no OA data, so a reader blocked in read() and a poller blocked
> in poll() stay blocked until the stream dies. Check that unbind wakes
> them up with ENODEV and POLLERR | POLLHUP.
>
> Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

Looks good,
Reviewed-by: Shekhar Chauhan <shekhar.chauhan@intel.com>

> ---
> v2: Call pthread_cancel() before pthread_join() (Shekhar)
> ---
>   tests/intel/xe_oa.c | 147 ++++++++++++++++++++++++++++++++++++++++++--
>   1 file changed, 141 insertions(+), 6 deletions(-)
>
> diff --git a/tests/intel/xe_oa.c b/tests/intel/xe_oa.c
> index cd4d694ea5f6..d713c42ba009 100644
> --- a/tests/intel/xe_oa.c
> +++ b/tests/intel/xe_oa.c
> @@ -17,6 +17,7 @@
>   #include <dirent.h>
>   #include <time.h>
>   #include <poll.h>
> +#include <pthread.h>
>   #include <math.h>
>   
>   #include "drm.h"
> @@ -2864,6 +2865,7 @@ static bool mem_is_zero(const void *vaddr, size_t len)
>   }
>   
>   #define UNBIND_CLOSE_BEFORE_REBIND	(1 << 0)
> +#define UNBIND_STREAM_DISABLED		(1 << 1)
>   
>   #define UNBIND_MAX_STREAMS	16
>   
> @@ -2878,12 +2880,24 @@ struct unbind_stream {
>   	size_t size;
>   };
>   
> +struct unbind_waiter {
> +	pthread_t thread;
> +	int fd;
> +	size_t report_size;
> +	int ret;
> +	int err;
> +	short revents;
> +};
> +
>   static char unbind_pci_slot[NAME_MAX];
>   static bool unbind_state_stale;
>   static struct unbind_stream unbind_streams[UNBIND_MAX_STREAMS];
>   static int unbind_num_streams;
> +static struct unbind_waiter unbind_reader_waiter, unbind_poller_waiter;
> +static bool unbind_waiters_started;
>   
> -static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_unit *oau)
> +static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_unit *oau,
> +			       unsigned int flags)
>   {
>   	struct intel_xe_perf_metric_set *test_set = oa_unit_metric_set(oau);
>   	uint64_t fmt = test_set->perf_oa_format;
> @@ -2904,6 +2918,10 @@ static void unbind_stream_open(struct unbind_stream *s, const struct drm_xe_oa_u
>   	s->properties[n++] = __ff(fmt);
>   	s->properties[n++] = DRM_XE_OA_PROPERTY_OA_PERIOD_EXPONENT;
>   	s->properties[n++] = oa_exponent_default;
> +	if (flags & UNBIND_STREAM_DISABLED) {
> +		s->properties[n++] = DRM_XE_OA_PROPERTY_OA_DISABLED;
> +		s->properties[n++] = true;
> +	}
>   	igt_assert_lte(n, ARRAY_SIZE(s->properties));
>   
>   	s->param.num_properties = n / 2;
> @@ -2985,6 +3003,109 @@ static void unbind_stream_check_dead(struct unbind_stream *s, const char *when)
>   	igt_assert_eq(errno, ENODEV);
>   }
>   
> +/*
> + * Blocking read until it fails. Run on a disabled stream, which produces no OA data, so the
> + * read blocks until the stream dies.
> + */
> +static void *unbind_reader(void *arg)
> +{
> +	struct unbind_waiter *w = arg;
> +	size_t size = w->report_size * 64;
> +	uint8_t *buf = malloc(size);
> +
> +	/* No igt_assert outside the main thread, report through the waiter result */
> +	if (!buf) {
> +		w->ret = -1;
> +		w->err = ENOMEM;
> +		return NULL;
> +	}
> +
> +	/* buf must be freed if the thread is cancelled while blocked in read() */
> +	pthread_cleanup_push(free, buf);
> +	do {
> +		w->ret = read(w->fd, buf, size);
> +		w->err = errno;
> +	} while (w->ret > 0 || (w->ret < 0 && (w->err == EINTR || w->err == EIO)));
> +	pthread_cleanup_pop(1);
> +
> +	return NULL;
> +}
> +
> +/* Poll until the stream reports an error, also on a disabled stream so it blocks */
> +static void *unbind_poller(void *arg)
> +{
> +	struct unbind_waiter *w = arg;
> +	struct pollfd pfd = { .fd = w->fd, .events = POLLIN };
> +
> +	do {
> +		pfd.revents = 0;
> +		w->ret = poll(&pfd, 1, -1);
> +		w->err = errno;
> +	} while ((w->ret > 0 && !(pfd.revents & (POLLERR | POLLHUP))) ||
> +		 (w->ret < 0 && w->err == EINTR));
> +
> +	w->revents = pfd.revents;
> +	return NULL;
> +}
> +
> +static void unbind_waiters_start(struct unbind_stream *s)
> +{
> +	struct unbind_waiter *reader = &unbind_reader_waiter, *poller = &unbind_poller_waiter;
> +
> +	memset(reader, 0, sizeof(*reader));
> +	memset(poller, 0, sizeof(*poller));
> +	reader->fd = s->fd;
> +	poller->fd = s->fd;
> +	reader->report_size = s->report_size;
> +
> +	igt_assert_eq(pthread_create(&reader->thread, NULL, unbind_reader, reader), 0);
> +	if (pthread_create(&poller->thread, NULL, unbind_poller, poller)) {
> +		/* The reader is blocked in read(), cancel it to wake it up */
> +		pthread_cancel(reader->thread);
> +		pthread_join(reader->thread, NULL);
> +		igt_assert_f(false, "failed to create poller thread\n");
> +	}
> +	unbind_waiters_started = true;
> +
> +	/* Let the waiters block */
> +	usleep(100 * 1000);
> +}
> +
> +static void unbind_waiters_join(void)
> +{
> +	struct unbind_waiter *reader = &unbind_reader_waiter, *poller = &unbind_poller_waiter;
> +
> +	igt_set_timeout(60, "OA stream waiters not woken up on unbind");
> +	pthread_join(reader->thread, NULL);
> +	pthread_join(poller->thread, NULL);
> +	unbind_waiters_started = false;
> +	igt_reset_timeout();
> +
> +	igt_debug("reader: ret=%d errno=%s\n", reader->ret, strerror(reader->err));
> +	igt_assert_eq(reader->ret, -1);
> +	igt_assert_eq(reader->err, ENODEV);
> +
> +	igt_debug("poller: ret=%d revents=0x%x\n", poller->ret, poller->revents);
> +	igt_assert_eq(poller->ret, 1);
> +	igt_assert_eq(poller->revents, POLLERR | POLLHUP);
> +}
> +
> +/*
> + * Stop waiters left behind by a test that bailed out, e.g. a failed unbind or waiters that
> + * were not woken up by it. They are still blocked in read()/poll(), so cancel them.
> + */
> +static void unbind_waiters_cancel(void)
> +{
> +	if (!unbind_waiters_started)
> +		return;
> +
> +	pthread_cancel(unbind_reader_waiter.thread);
> +	pthread_cancel(unbind_poller_waiter.thread);
> +	pthread_join(unbind_reader_waiter.thread, NULL);
> +	pthread_join(unbind_poller_waiter.thread, NULL);
> +	unbind_waiters_started = false;
> +}
> +
>   /*
>    * Restore a bound device and fresh device state if an unbind/rebind test bailed out
>    * half way, so the remaining subtests can run.
> @@ -2994,6 +3115,8 @@ static void unbind_rebind_recover(void)
>   	char path[PATH_MAX];
>   	int i;
>   
> +	unbind_waiters_cancel();
> +
>   	for (i = 0; i < unbind_num_streams; i++) {
>   		struct unbind_stream *s = &unbind_streams[i];
>   
> @@ -3021,24 +3144,32 @@ static void unbind_rebind_recover(void)
>   /**
>    * SUBTEST: unbind-rebind-stream
>    * Description: Open OA streams with mmapped OA buffers and test the effects of unbind
> - *		and rebind: streams die, mmaps read a zeroed dummy page and refuse access
> - *		through /proc/self/mem, no new streams can be opened on the removed device
> - *		and the device works after rebind.
> + *		and rebind: streams die, waiters are woken up, mmaps read a zeroed dummy
> + *		page and refuse access through /proc/self/mem, no new streams can be
> + *		opened on the removed device and the device works after rebind.
>    */
>   static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int flags)
>   {
>   	struct unbind_stream *streams = unbind_streams;
>   	struct unbind_stream *primary = &streams[0];
> +	bool disabled = flags & UNBIND_STREAM_DISABLED;
>   	int ret, i;
>   
>   	igt_device_get_pci_slot_name(drm_fd, unbind_pci_slot);
>   	igt_debug("Device %s\n", unbind_pci_slot);
>   
>   	unbind_num_streams = 0;
> -	unbind_stream_open(&streams[unbind_num_streams++], oau0);
> +	unbind_stream_open(&streams[unbind_num_streams++], oau0, flags);
>   	igt_debug("Opened %d OA stream(s)\n", unbind_num_streams);
>   
> -	unbind_stream_check_live(primary);
> +	/*
> +	 * A disabled stream produces no OA data, so a reader and a poller stay blocked on it
> +	 * until unbind kills the stream
> +	 */
> +	if (disabled)
> +		unbind_waiters_start(primary);
> +	else
> +		unbind_stream_check_live(primary);
>   
>   	/* Guard against a wedged unbind/bind */
>   	igt_set_timeout(60, "xe unbind timed out (wedged?)");
> @@ -3049,6 +3180,9 @@ static void test_unbind_rebind(const struct drm_xe_oa_unit *oau0, unsigned int f
>   	igt_reset_timeout();
>   	igt_assert_f(ret == 0, "xe unbind failed: %s\n", strerror(-ret));
>   
> +	if (disabled)
> +		unbind_waiters_join();
> +
>   	for (i = 0; i < unbind_num_streams; i++)
>   		unbind_stream_check_dead(&streams[i], "after-unbind");
>   
> @@ -5568,6 +5702,7 @@ int igt_main_args("b:td", long_options, help_str, opt_handler, NULL)
>   		} unbind_variants[] = {
>   			{ "close", UNBIND_CLOSE_BEFORE_REBIND },
>   			{ "open", 0 },
> +			{ "disabled", UNBIND_STREAM_DISABLED },
>   		};
>   
>   		for (int i = 0; i < ARRAY_SIZE(unbind_variants); i++) {

-- 
Shekhar Chauhan
Linux Graphics Software Engineer
Linux Platform Enabling
Intel Corporation

