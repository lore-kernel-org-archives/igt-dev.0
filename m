Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55478606A31F
	for <igt-dev@archiver.kernel.org>; Wed, 30 Dec 2026 10:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KN5qpadc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0386C10E190;
	Wed, 30 Dec 2026 10:04:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 66C3A10E190
 for <igt-dev@lists.freedesktop.org>; Wed, 30 Dec 2026 10:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798625003; x=1830161003;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=un9+V4i0CC5by+Rp9/t9nGWwV3Mb30gOxEWzXtmhF70=;
 b=KN5qpadcCrecG/YT0VOVD+kctjZUTvaB/s+knkwjret8ZN3IkHiAH3kG
 tKgw5r0ljisLk7xw+maYdoQ7ufmc+EjgquCZLfm9fQJKrz42wlr3w+Gt7
 3txGvC7GsJj01JNhpOw1ciO0D8zrUu3ayq/SWPuN8DlJ+tpgy1RBb11TE
 NMjmc5C2L/sa9YTgT8PfkUVaDAQ51d6UpnLJZbyM2VE29o4uosIgXXRnU
 WM2kdcRaDfd2uUU7O+fndBPp9mF1mc+62SEM8gCM1QS20R9UsxlWkZi2X
 WyufSVKMBhr9SN8prsV3lHn8yk0y9KbK9k4Arci4m445wb+FP//1XRB4O Q==;
X-CSE-ConnectionGUID: l/VwoAHGRZeY6E+a25lkZw==
X-CSE-MsgGUID: Tsh2oOLLSgeXWLjorEEllQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7405337"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7405337"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:03:23 -0800
X-CSE-ConnectionGUID: EL1j+aABR+mef9jAFuySxw==
X-CSE-MsgGUID: sxKZkllORZScaxIRsQsaMA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20321878"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 02:03:23 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:03:21 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 02:03:21 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.53) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 02:03:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=t8UCeaCHTSQE5ama1TrPs3Pi2zaf480iv9Ygo0tBOAS0pJxi7YyRoysSORjRjhvQ5PGr1a+qkidttAZiim5gtA+xCbgX/SV1ZFbPEnCMipY2z26jksie0lD66kdTmbXfGbVZPXLhA9eDq9yOMlw0CO73D304Eg2nQZ7l1GmnZN6hH8kmBdnjgwadVBYgc1xChhhVoi3iDDHy6xoiTZUyJ8qnpV7nZscXRkQsEUANs1xFjj/sYzlDjCXCKMB2z1ofFy/Az3BfYWBZwR/+5H+xSyXgcxjMm0Zi3zBchs+mIEKIyissZzTMdhX8p2bgwaW8YRAgfgFDlX/oNEFi5IOt7Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=un9+V4i0CC5by+Rp9/t9nGWwV3Mb30gOxEWzXtmhF70=;
 b=iEc9tIani4vD2dIOHZU/jJgmtFBwWItX+DIfY4HBfSl3r97/bLGaiucdtyvmWKz7599RycXaqJKOOWqeAnnPq/Jgd8qjlMAUJBJw9Ncxr7YPfTbHXkmtgj39lMrhxSpGCeHDV8bwLK785KlngzQuo8szmCVDrPFtt5UV2rNQAWii5QzvWHlJYNdpSMy6kSjgcj8V0kGHoMUVaALmp4g0lfnYRGUsJvYIiJ4KfZ6yLEJ7lfQGv6jbGnnmcANNQQNhZlYWeOZwX0hAsCnd5nmISLsaLBS8I7E6gsmXCXp5dW5UyfM2KTA8g4s6Jnp5oBJhAwYkLVnlUZj8NSU2/tBboA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH3PR11MB8140.namprd11.prod.outlook.com (2603:10b6:610:15b::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 10:03:11 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 10:03:10 +0000
Date: Wed, 30 Dec 2026 11:03:06 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t v2 3/9] lib/xe/xe_sriov_vgpu_profiles: Add PF VGPU
 profiles debugfs helpers
Message-ID: <20261230100306.bmthwzkbos6qqqqp@intel.com>
References: <20261229161920.209569-1-marcin.bernatowicz@linux.intel.com>
 <20261229161920.209569-4-marcin.bernatowicz@linux.intel.com>
 <20261230095748.cjws5eo2pvs43qy4@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261230095748.cjws5eo2pvs43qy4@intel.com>
X-ClientProxiedBy: TL0P290CA0004.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH3PR11MB8140:EE_
X-MS-Office365-Filtering-Correlation-Id: b741060a-a553-4368-887f-08df665c1c4c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261022113327099003|261026121527099003|261022105027099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261022075727099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: Dw/rYsShH7Uzg7beywdz42+adICSPlAhTIqErRdBow4waCRq665mPA2rMZ1XjvrC6Ae6to7j1v9MTQHv5V7LODVIv16glVBGYxjylVA8wEitKs+pzUCimvFUrr3EmbXfaF/iY9VuQ6TBWFS2wEBEt6RDvUmQtMtk8KgimGPuC8SBNo8rBBnMvCOig3RowxPCI94wM6Db2NAhUjtlLtx5yXbT47hJHqO7Yo7uRegWfVknZwNvRdxFpdEx/gjDTxPuyPJI5IcEGAVnCZRAO4bY2uJXvucqGLeceOlOxoVtkAnf/lZx0IFPhuARiH9oDdNAimbFnpDA1r8lUu2Y4mFlFWyIABs8cCdlIBsXbMrtdRfi+dxLRBj/HRrKvOsienMMV9K6S1mC9x6XJ14ocqW+3M3y8eBjtx58hjMJvUDvyDiouBJVS4u89L5oD4pUzmEEYV3JyVx0rbmZJ7X8kUrI0Z8iMCiZOHPkpz4NTgKGwk5ffi90qo6GuorSKOrQJBhOkLWmUAgMGCIwCC9iNxCx0v2JxHpQuwNHDWTvkN3/Z7jRtdF09Urgem5Le+gh2swXsnzBKUiyz3IWIhILBYSwkO5Ktr9OuCUzcq7QL//cQ+F9LpbwHMnG01NB/jCfoxFJVRKyixShibGfcaufqBIZnjBkL0cphc+QMfI4syQrMhM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022113327099003)(261026121527099003)(261022105027099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022075727099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MUpGVnZ2NjJFSEIxc28vUStpSXUzNDVCL1lkTXFmaXdMU1RYcjZyTkhWMlVU?=
 =?utf-8?B?dmJHa2tZYmJRSytvaDF6aTZYYzhDWVpjT2RZT1Z5NDJMOUJnV0lTUm5EVTVw?=
 =?utf-8?B?MUFQZE5CTm1ZZU1WbFVLeFFqRGhPb1hDTzhjUzBWb0V6eEVmbytJdzl1R201?=
 =?utf-8?B?RGNxMWlmR2UvKytxMjhWL0xGY0xzTWFoYmVvRjFqeFdVYXNmQVlxTWpkbVJm?=
 =?utf-8?B?N3dMeTNmYmZkby9pbk5NYk9MeDVWZnE2VytnOVpOQVEvM0U3Y2V6b2dlUkw1?=
 =?utf-8?B?QkN4SCsrTk5zaWRUR1RFTDJZSGVka0F3VjhUSkl6VkhnMkhENnJmT0ovalk2?=
 =?utf-8?B?YXI1Y0QvbVJkL0VLVEdDUzErd2ZDM0pzL2JrUGsyS0xWRUd0LzZNSDBSRGVM?=
 =?utf-8?B?dDdzRDk4Mm94Q0RocENkcktBMmlKcEtRV29oWTIrSGh2enVVdDVrU1dhTURq?=
 =?utf-8?B?dDArODd0dm9CME5YamRHSnE1UVlXT2M4dUtaRUJ0TlFpTVYyTW4yWGV2WWRZ?=
 =?utf-8?B?T2pWZjllN2tOWXNBY0NheFFscUJEblcyb2IwSWxxVjZkaFVyd3BkeU0wOW53?=
 =?utf-8?B?UjFuL0lTRGFWWDNSVFlqZWZMYmZ6dXA5TkNlKzVESzFGYVJST3JvLzJMblpj?=
 =?utf-8?B?bWE3ZGROUTJZa2g3WTB3RmpxbEtYMUJoRzI4eitiYXJ6K0hrZlgzVUxuVGQ4?=
 =?utf-8?B?QXhnWW1keUF3ZW1uNFo4OGNVN1JoTUN0VWRGcTh3QmRwL0ltbHR0U09YMjRm?=
 =?utf-8?B?YmpZUzgzc2ZSMkpQOW92R1lTcTlUN1dyOFFrajhCaTlwc1RiTmZEMnhZam0r?=
 =?utf-8?B?aTczcTJKMVBTYlNoNTg1VGYxdCs0SGV4L3N1c1d2Q0RqUUtDYmlVVnVwaUJG?=
 =?utf-8?B?UWI2NStBRFNzUS82eWFybUs3ZUpRajBvcmg2cE5uRDBXbmU4Q3B5L1FmNk1y?=
 =?utf-8?B?RzZFU3VVdzRqWFIxSlRIVlpabmNBS3BHYzBySFF4L1EyMDZ1YmdRZFh2cThj?=
 =?utf-8?B?cW5aczQ2Rkc2QUE0VS9OMGxZTE9vdGdTeHl5N1BpTnlyaFg1T3Y3MUg5N09Q?=
 =?utf-8?B?dHZsdHVNZ2dZSXZEK3hocnlQV2hQTEY0WG1VWE9IelJNNjZIb0dDeCtOTzFT?=
 =?utf-8?B?M0RXRUVWTE5pNW1IQkVxbDhaZzZ5SGczSkh2TERKZlVmTjFpWmhrTHIxSDBV?=
 =?utf-8?B?bUxxcjhrYnJPQ2x3cVNjcVhDWEp6b1dGelFYL0FPQlVhNTRVczhOWGJ4UEZm?=
 =?utf-8?B?T1dabmlWMGo2RW9OM1NkMEp4UUJab1dsZFZBcWduZjMreVR3U0M5NEpGZ1Az?=
 =?utf-8?B?elI3ZlZqUVNTTWc0cUVYOWJKUXFqVFlrQ0Rnc1ZvV3V2Myt1bTBvbktvcEoy?=
 =?utf-8?B?aXJQd0paUjFReWdvZitVTk1sS3Vua1N4ZzdMUDFpN0NQK2dsemE0SHhYOTNs?=
 =?utf-8?B?VnBPSzIzOUNSdWpnMTNIWUFjWnBNS3hZT0U1RzUzbWRnRkRMOE0wdS83QmFT?=
 =?utf-8?B?TmcrclhOcExCWERRMnEvWk5zRVU2V25Db01ZR3pBQmNoWDUwcGYvdkpIS2Fx?=
 =?utf-8?B?bEhMNnpDVWxudTBmOTJsR2xqbHduaTM3SjJoZW5kelM5Qlk4c3ZlNllxdm5k?=
 =?utf-8?B?MGJndmk1ZzhZTUx0aWE1MlFnTEFMdkxNVW83WWpVVGVpWmFSMGY2KzBYRkdj?=
 =?utf-8?B?Q1dkWm85N0hDR2xTVEpTNVZEUEtDejZZalg1VVh0QTlxbDRTaWptMW8zaVlv?=
 =?utf-8?B?RWRNN2praGVBOWRReG1xbm0zZ3dZNXAwdGovT2w4cEROV1cwY3B5RVFWRlB2?=
 =?utf-8?B?WjFyNXdPanRiWWlwSXJ3aFo1WGNaelJvTU5sYmUyN0U5WkJhM1NTdFQ1elM1?=
 =?utf-8?B?aHVBSGNCd2dnaUlEK3RYRVREOEVoak85aFkyZDUwbTJFY1JwRUgyZVVxaU1l?=
 =?utf-8?B?cld2SDVaTEhsR2E4Y2lkYUl4MldyZkhXUUpTNzJqdHJCVy9WMFVuTm0yYlhQ?=
 =?utf-8?B?NG5iREVZcmdmYVRQaEQ3a05JbVV4aGsxZnhTNTZvQnZ6bVNQbFkxL2hrYS9X?=
 =?utf-8?B?Vi9PZDZVbHZyM0dRMWE3eVRtN2lFbXBUdlJmTmkrOXQ1Y2lhdFdtQ1VNN3Y3?=
 =?utf-8?B?U0V0NnNKelV1djBhWjdQRU03Z3Mvb0Q2NHNJT2hVcTg3SjVKMzIzblFZNFVR?=
 =?utf-8?B?MFZDRi9XSEF6WEdqdjNQWXloK215aW85Qml4RnJtamtFbVNRRVVPdGRDbGtq?=
 =?utf-8?B?TmE1bXVsbjRSb0ZPTVlHdndlNWRHdTROcjRVbTBVNkQ0ejVSZzlwZ2M4UHhr?=
 =?utf-8?B?TkdoRE0wQjNKanc3dU1pd1F4TzY1T3p5eWl1SzNFczZxSW1QNzBVTUVjTzdJ?=
 =?utf-8?Q?he6RvAPEx2d3Jcj4=3D?=
X-Exchange-RoutingPolicyChecked: Qqn1bo55fx6no4ABMnOcE8sxxgbaxXEftnIgRm0r4QnbWVAfZeQLdo8TS0ophDD99d9TH1ANqbt4TgV5RQg/ar1BDGaeUa2UgZm4g+MEdzyQ+V5wSoeUw0T1HHdwdBeJUVGhMtid5SgQu0LSWfj5jaeFKMtpPK9cbcEvLsBq/CkQLV00IWwLXzXUXUkskoi4k+47zvxUWuheTcqrKyAAYdfc0m96bs8LKQKcrBaDHh8WcmWPsQFShdZbrobU3/4PvLqzwBU0L3LqrpjOqLi4h23oYLp0+Zek+KkkucA29L/2+DmIMTORMThwyfo9NT5Dz0E9B3mpXrBK6zJlHXyrJA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b741060a-a553-4368-887f-08df665c1c4c
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 10:03:10.9357 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sgO8g5Nk4j0eOge6uz2iGWqpJ2ZuylAyT9tZrN1wAujaE/CCerYm7V2MiWWzuXS2elJ1zd0skWgqvpIMVEAUvrJnXxkcsqQKH84cBbN8T9k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8140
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

Piotr Piórkowski <piotr.piorkowski@intel.com> wrote on śro [2026-gru-30 10:57:48 +0100]:
> Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-29 17:19:13 +0100]:
> > Add helpers for the Xe PF debugfs attributes related to VGPU profiles:
> > 
> >  - sriov/profiles_import: write-only, the blob is imported once the
> >    last reference to the file is closed and the result is reported by
> >    close(), so the import helpers report the first error from open(),
> >    write() or close(). Opening with O_TRUNC replaces all profiles,
> >    which is exposed as the @replace flag, and an empty replace deletes
> >    them all. The open, write and close steps are also available
> >    separately, for tests that write the blob in many steps, share the
> >    open file or select a profile before closing it.
> >  - sriov/profiles_info: details about available profiles, with a helper
> >    to get the number of profiles.
> >  - sriov/provisioning_mode: list of available modes (auto, custom and
> >    VGPU profile names) with the active one selected, plus helpers to
> >    select a mode or enable a VGPU profile.
> > 
> > The helpers come in the usual flavors: '__' variants that return
> > -errno, and throwing variants that assert.
> > 
> > Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> > Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> > Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> > Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> > Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> > ---
> > v2:
> >   - Add raw import open/write/close helpers, used to test multiple writes,
> >     shared fds and failing writes
> > ---
> >  lib/meson.build                 |   1 +
> >  lib/xe/xe_sriov_vgpu_profiles.c | 342 ++++++++++++++++++++++++++++++++
> >  lib/xe/xe_sriov_vgpu_profiles.h |  41 ++++
> >  3 files changed, 384 insertions(+)
> >  create mode 100644 lib/xe/xe_sriov_vgpu_profiles.c
> >  create mode 100644 lib/xe/xe_sriov_vgpu_profiles.h
> > 
> > diff --git a/lib/meson.build b/lib/meson.build
> > index f041908d8..dabf7dfdb 100644
> > --- a/lib/meson.build
> > +++ b/lib/meson.build
> > @@ -141,6 +141,7 @@ lib_sources = [
> >  	'xe/xe_sriov_debugfs.c',
> >  	'xe/xe_sriov_provisioning.c',
> >  	'xe/xe_sriov_vgpu_blob.c',
> > +	'xe/xe_sriov_vgpu_profiles.c',
> >  	'xe/xe_util.c',
> >  	'xe/xe_wa.c',
> >  
> > diff --git a/lib/xe/xe_sriov_vgpu_profiles.c b/lib/xe/xe_sriov_vgpu_profiles.c
> > new file mode 100644
> > index 000000000..48024fd09
> > --- /dev/null
> > +++ b/lib/xe/xe_sriov_vgpu_profiles.c
> > @@ -0,0 +1,342 @@
> > +// SPDX-License-Identifier: MIT
> > +/*
> > + * Copyright © 2026 Intel Corporation
> > + */
> > +
> > +#include <errno.h>
> > +#include <fcntl.h>
> > +#include <stdio.h>
> > +#include <stdlib.h>
> > +#include <string.h>
> > +#include <unistd.h>
> > +
> > +#include "igt_core.h"
> > +#include "igt_debugfs.h"
> > +#include "igt_sysfs.h"
> > +#include "igt_sysfs_choice.h"
> > +#include "xe/xe_sriov_vgpu_blob.h"
> > +#include "xe/xe_sriov_vgpu_profiles.h"
> > +
> > +/**
> > + * SECTION:xe_sriov_vgpu_profiles
> > + * @short_description: PF VGPU profiles debugfs helpers
> > + * @title: Xe SR-IOV VGPU profiles
> > + * @include: xe/xe_sriov_vgpu_profiles.h
> > + *
> > + * Helpers for the Xe PF debugfs attributes used to import VGPU profiles
> > + * (sriov/profiles_import), list them (sriov/profiles_info) and to select
> > + * the provisioning mode or the VGPU profile (sriov/provisioning_mode).
> > + */
> > +
> > +#define PROFILES_IMPORT		"sriov/profiles_import"
> > +#define PROFILES_INFO		"sriov/profiles_info"
> > +#define PROVISIONING_MODE	"sriov/provisioning_mode"
> > +
> > +/**
> > + * xe_sriov_pf_vgpu_profiles_supported - Check if PF supports VGPU profiles
> > + * @pf: PF device file descriptor
> > + *
> > + * Return: true if all VGPU profiles debugfs attributes are available.
> > + */
> > +bool xe_sriov_pf_vgpu_profiles_supported(int pf)
> > +{
> > +	return igt_debugfs_exists(pf, PROFILES_IMPORT, O_WRONLY) &&
> > +	       igt_debugfs_exists(pf, PROFILES_INFO, O_RDONLY) &&
> > +	       igt_debugfs_exists(pf, PROVISIONING_MODE, O_RDWR);
> > +}
> > +
> > +/**
> > + * __xe_sriov_pf_vgpu_profiles_import_open - Open the VGPU profiles import attribute
> > + * @pf: PF device file descriptor
> > + * @replace: replace all available profiles instead of appending
> > + *
> > + * Low level helpers for tests that need more control than
> > + * __xe_sriov_pf_vgpu_profiles_import() gives, like writing in many steps or
> > + * sharing the open file. The driver imports the profiles when the last
> > + * reference to the open file is closed, and reports the outcome from close(),
> > + * see __xe_sriov_pf_vgpu_profiles_import_close().
> > + * With @replace the file is opened with O_TRUNC, which fails with -EBUSY if
> > + * any profile is in use.
> > + *
> > + * Return: the file descriptor to be closed by the caller, or -errno.
> > + */
> > +int __xe_sriov_pf_vgpu_profiles_import_open(int pf, bool replace)
> > +{
> > +	int dirfd, fd;
> > +
> > +	dirfd = igt_debugfs_dir(pf);
> > +	igt_assert_fd(dirfd);
> 
> I think the __ variants are expected not to assert, and this one is also
> reached from exit_cleanup() through __xe_sriov_pf_vgpu_profiles_delete_all(),
> as is __xe_sriov_pf_provisioning_mode_set(). A failed assert in an exit
> handler ends with _exit(), skipping the rest of the cleanup. Could you return
> an error instead, here and in __xe_sriov_pf_provisioning_mode_read() and
> __xe_sriov_pf_provisioning_mode_set()?
> 
> Thanks,
> Piotr
> 
> > +
> > +	fd = openat(dirfd, PROFILES_IMPORT, O_WRONLY | (replace ? O_TRUNC : 0));
> > +	close(dirfd);
> > +
> > +	return fd < 0 ? -errno : fd;
> > +}
> > +
> > +/**
> > + * __xe_sriov_pf_vgpu_profiles_import_write - Write to the VGPU profiles import attribute
> > + * @fd: file descriptor from __xe_sriov_pf_vgpu_profiles_import_open()
> > + * @buf: data to write
> > + * @len: number of bytes to write
> > + *
> > + * Calls write() until all @len bytes are written or an error happens. Write
> > + * errors don't discard the data already written, but make the import fail
> > + * when the file is closed.
> > + *
> > + * Return: 0 on success, -errno of the failing write() otherwise.
> > + */
> > +int __xe_sriov_pf_vgpu_profiles_import_write(int fd, const void *buf, size_t len)
> > +{
> > +	const char *p = buf;
> > +
> > +	while (len) {
> > +		ssize_t n = write(fd, p, len);
> > +
> > +		if (n < 0)
> > +			return -errno;

nit: igt_writen() retries on EINTR/EAGAIN, maybe do the same, and bail out
if write() returns 0 rather than loop forever.
> > +		p += n;
> > +		len -= n;
> > +	}
> > +
> > +	return 0;
> > +}
> > +
> > +/**
> > + * __xe_sriov_pf_vgpu_profiles_import_close - Close the VGPU profiles import attribute
> > + * @fd: file descriptor from __xe_sriov_pf_vgpu_profiles_import_open()
> > + *
> > + * Return: 0 on success, -errno from close() otherwise. If this is not the last
> > + * file descriptor of the open file, the import is not done yet and this
> > + * returns 0.
> > + */
> > +int __xe_sriov_pf_vgpu_profiles_import_close(int fd)
> > +{
> > +	return close(fd) ? -errno : 0;
> > +}
> > +
> > +/**
> > + * __xe_sriov_pf_vgpu_profiles_import - Import VGPU profiles from a buffer
> > + * @pf: PF device file descriptor
> > + * @buf: the blob
> > + * @len: size of the blob in bytes
> > + * @replace: replace all available profiles instead of appending
> > + *
> > + * The driver imports the profiles when the last reference to the open file
> > + * is closed, and reports the outcome from close(), so errors from open(),
> > + * write() and close() are all reported by this helper.
> > + * With @replace the file is opened with O_TRUNC, and an empty @buf (with
> > + * @len equal 0) deletes all available profiles.
> > + *
> > + * Return: 0 on success, -errno of the first failing step otherwise.
> > + */
> > +int __xe_sriov_pf_vgpu_profiles_import(int pf, const void *buf, size_t len, bool replace)
> > +{
> > +	int fd, ret, err;
> > +
> > +	fd = __xe_sriov_pf_vgpu_profiles_import_open(pf, replace);
> > +	if (fd < 0)
> > +		return fd;
> > +
> > +	ret = __xe_sriov_pf_vgpu_profiles_import_write(fd, buf, len);
> > +	err = __xe_sriov_pf_vgpu_profiles_import_close(fd);
> > +
> > +	return ret ?: err;
> > +}
> > +
> > +/**
> > + * __xe_sriov_pf_vgpu_profiles_import_blob - Import VGPU profiles from a blob
> > + * @pf: PF device file descriptor
> > + * @blob: the blob built using xe_sriov_vgpu_blob helpers
> > + * @replace: replace all available profiles instead of appending
> > + *
> > + * See __xe_sriov_pf_vgpu_profiles_import().
> > + *
> > + * Return: 0 on success, -errno otherwise.
> > + */
> > +int __xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> > +					    bool replace)
> > +{
> > +	return __xe_sriov_pf_vgpu_profiles_import(pf, blob->dw, xe_vgpu_blob_size(blob),
> > +						  replace);
> > +}
> > +
> > +/**
> > + * xe_sriov_pf_vgpu_profiles_import_blob - Import VGPU profiles from a blob
> > + * @pf: PF device file descriptor
> > + * @blob: the blob built using xe_sriov_vgpu_blob helpers
> > + * @replace: replace all available profiles instead of appending
> > + *
> > + * A throwing version of __xe_sriov_pf_vgpu_profiles_import_blob().
> > + */
> > +void xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> > +					   bool replace)
> > +{
> > +	int ret = __xe_sriov_pf_vgpu_profiles_import_blob(pf, blob, replace);
> > +
> > +	igt_assert_f(!ret, "VGPU profiles import failed (%s)\n", strerror(-ret));
> > +}
> > +
> > +/**
> > + * __xe_sriov_pf_vgpu_profiles_delete_all - Delete all VGPU profiles
> > + * @pf: PF device file descriptor
> > + *
> > + * Return: 0 on success, -errno otherwise (-EBUSY if any profile is in use).
> > + */
> > +int __xe_sriov_pf_vgpu_profiles_delete_all(int pf)
> > +{
> > +	return __xe_sriov_pf_vgpu_profiles_import(pf, NULL, 0, true);
> > +}
> > +
> > +/**
> > + * xe_sriov_pf_vgpu_profiles_delete_all - Delete all VGPU profiles
> > + * @pf: PF device file descriptor
> > + *
> > + * A throwing version of __xe_sriov_pf_vgpu_profiles_delete_all().
> > + */
> > +void xe_sriov_pf_vgpu_profiles_delete_all(int pf)
> > +{
> > +	int ret = __xe_sriov_pf_vgpu_profiles_delete_all(pf);
> > +
> > +	igt_assert_f(!ret, "Failed to delete VGPU profiles (%s)\n", strerror(-ret));
> > +}
> > +
> > +/**
> > + * xe_sriov_pf_vgpu_profiles_info - Read the VGPU profiles details
> > + * @pf: PF device file descriptor
> > + *
> > + * Return: newly allocated text from the profiles_info attribute, which the
> > + * caller must free(). Asserts on failure.
> > + */
> > +char *xe_sriov_pf_vgpu_profiles_info(int pf)
> > +{
> > +	char *info;
> > +	int dirfd;
> > +
> > +	dirfd = igt_debugfs_dir(pf);
> > +	igt_assert_fd(dirfd);
> > +	info = igt_sysfs_get(dirfd, PROFILES_INFO);
> > +	close(dirfd);
> > +	igt_assert(info);
> > +
> > +	return info;
> > +}
> > +
> > +/**
> > + * xe_sriov_pf_vgpu_profiles_count - Get the number of available VGPU profiles
> > + * @pf: PF device file descriptor
> > + *
> > + * Return: the number of profiles reported by profiles_info.
> > + */
> > +int xe_sriov_pf_vgpu_profiles_count(int pf)
> > +{

nit: it never returns an error and parses %u, so unsigned int would fit better.

With the asserts in the __ helpers addressed:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> > +	char *info = xe_sriov_pf_vgpu_profiles_info(pf);
> > +	unsigned int count;
> > +	int ret;
> > +
> > +	ret = sscanf(info, "Number of profiles: %u", &count);
> > +	igt_assert_f(ret == 1, "Unexpected profiles_info format:\n%s\n", info);
> > +	free(info);
> > +
> > +	return count;
> > +}
> > +
> > +/**
> > + * __xe_sriov_pf_provisioning_mode_read - Read the available provisioning modes
> > + * @pf: PF device file descriptor
> > + * @choice: where to store the parsed modes
> > + *
> > + * The modes always include "auto" and "custom", followed by names of all
> > + * available VGPU profiles. The active mode is marked as selected.
> > + *
> > + * The result is limited by the size of &struct igt_sysfs_choice, which can
> > + * hold the maximum number of VGPU profiles.
> > + *
> > + * Return: 0 on success, negative error code otherwise.
> > + */
> > +int __xe_sriov_pf_provisioning_mode_read(int pf, struct igt_sysfs_choice *choice)
> > +{
> > +	int dirfd, ret;
> > +
> > +	dirfd = igt_debugfs_dir(pf);
> > +	igt_assert_fd(dirfd);
> > +	ret = igt_sysfs_choice_read(dirfd, PROVISIONING_MODE, choice);
> > +	close(dirfd);
> > +
> > +	return ret;
> > +}
> > +
> > +/**
> > + * xe_sriov_pf_provisioning_mode_active - Get the active provisioning mode
> > + * @pf: PF device file descriptor
> > + * @choice: storage for the parsed modes, it owns the returned string
> > + *
> > + * Return: name of the active mode (auto, custom or the VGPU profile name),
> > + * valid as long as @choice is. Asserts on failure.
> > + */
> > +const char *xe_sriov_pf_provisioning_mode_active(int pf, struct igt_sysfs_choice *choice)
> > +{
> > +	const char *active;
> > +
> > +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, choice), 0);
> > +	active = igt_sysfs_choice_selected(choice);
> > +	igt_assert(active);
> > +
> > +	return active;
> > +}
> > +
> > +/**
> > + * xe_sriov_pf_vgpu_profile_exists - Check if the VGPU profile is available
> > + * @pf: PF device file descriptor
> > + * @name: profile name
> > + *
> > + * Return: true if @name is listed among available provisioning modes.
> > + */
> > +bool xe_sriov_pf_vgpu_profile_exists(int pf, const char *name)
> > +{
> > +	struct igt_sysfs_choice choice;
> > +
> > +	igt_assert_eq(__xe_sriov_pf_provisioning_mode_read(pf, &choice), 0);
> > +
> > +	return igt_sysfs_choice_find(&choice, name) >= 0;
> > +}
> > +
> > +/**
> > + * __xe_sriov_pf_provisioning_mode_set - Select the provisioning mode or profile
> > + * @pf: PF device file descriptor
> > + * @mode: "auto", "custom" or the name of a VGPU profile
> > + *
> > + * Selecting a VGPU profile disables any enabled VFs (if not assigned) and
> > + * enables the number of VFs defined by the profile, provisioned accordingly.
> > + *
> > + * Return: 0 on success, -errno otherwise.
> > + */
> > +int __xe_sriov_pf_provisioning_mode_set(int pf, const char *mode)
> > +{
> > +	int dirfd, ret;
> > +	size_t len = strlen(mode);
> > +
> > +	dirfd = igt_debugfs_dir(pf);
> > +	igt_assert_fd(dirfd);
> > +	ret = igt_sysfs_write(dirfd, PROVISIONING_MODE, mode, len);
> > +	close(dirfd);
> > +
> > +	if (ret < 0)
> > +		return ret;
> > +
> > +	return ret == (int)len ? 0 : -EIO;
> > +}
> > +
> > +/**
> > + * xe_sriov_pf_provisioning_mode_set - Select the provisioning mode or profile
> > + * @pf: PF device file descriptor
> > + * @mode: "auto", "custom" or the name of a VGPU profile
> > + *
> > + * A throwing version of __xe_sriov_pf_provisioning_mode_set().
> > + */
> > +void xe_sriov_pf_provisioning_mode_set(int pf, const char *mode)
> > +{
> > +	int ret = __xe_sriov_pf_provisioning_mode_set(pf, mode);
> > +
> > +	igt_assert_f(!ret, "Failed to select provisioning mode '%s' (%s)\n",
> > +		     mode, strerror(-ret));
> > +}
> > diff --git a/lib/xe/xe_sriov_vgpu_profiles.h b/lib/xe/xe_sriov_vgpu_profiles.h
> > new file mode 100644
> > index 000000000..293abbd67
> > --- /dev/null
> > +++ b/lib/xe/xe_sriov_vgpu_profiles.h
> > @@ -0,0 +1,41 @@
> > +/* SPDX-License-Identifier: MIT */
> > +/*
> > + * Copyright © 2026 Intel Corporation
> > + */
> > +
> > +#ifndef __XE_SRIOV_VGPU_PROFILES_H__
> > +#define __XE_SRIOV_VGPU_PROFILES_H__
> > +
> > +#include <stdbool.h>
> > +#include <stddef.h>
> > +
> > +/* Provisioning modes always available, VGPU profile names are the other ones */
> > +#define XE_SRIOV_PF_MODE_AUTO	"auto"
> > +#define XE_SRIOV_PF_MODE_CUSTOM	"custom"
> > +
> > +struct igt_sysfs_choice;
> > +struct xe_vgpu_blob;
> > +
> > +bool xe_sriov_pf_vgpu_profiles_supported(int pf);
> > +
> > +int __xe_sriov_pf_vgpu_profiles_import_open(int pf, bool replace);
> > +int __xe_sriov_pf_vgpu_profiles_import_write(int fd, const void *buf, size_t len);
> > +int __xe_sriov_pf_vgpu_profiles_import_close(int fd);
> > +int __xe_sriov_pf_vgpu_profiles_import(int pf, const void *buf, size_t len, bool replace);
> > +int __xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> > +					    bool replace);
> > +void xe_sriov_pf_vgpu_profiles_import_blob(int pf, const struct xe_vgpu_blob *blob,
> > +					   bool replace);
> > +int __xe_sriov_pf_vgpu_profiles_delete_all(int pf);
> > +void xe_sriov_pf_vgpu_profiles_delete_all(int pf);
> > +
> > +char *xe_sriov_pf_vgpu_profiles_info(int pf);
> > +int xe_sriov_pf_vgpu_profiles_count(int pf);
> > +bool xe_sriov_pf_vgpu_profile_exists(int pf, const char *name);
> > +
> > +int __xe_sriov_pf_provisioning_mode_read(int pf, struct igt_sysfs_choice *choice);
> > +const char *xe_sriov_pf_provisioning_mode_active(int pf, struct igt_sysfs_choice *choice);
> > +int __xe_sriov_pf_provisioning_mode_set(int pf, const char *mode);
> > +void xe_sriov_pf_provisioning_mode_set(int pf, const char *mode);
> > +
> > +#endif /* __XE_SRIOV_VGPU_PROFILES_H__ */
> > -- 
> > 2.53.0
> > 
> 
> -- 

-- 
