Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E0F606A31F
	for <igt-dev@archiver.kernel.org>; Mon, 28 Dec 2026 14:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dwW/sRNr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D66DA10EF1F;
	Mon, 28 Dec 2026 14:48:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3ACB110E932
 for <igt-dev@lists.freedesktop.org>; Mon, 28 Dec 2026 14:47:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798469257; x=1830005257;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=ErcbNt95+R0Mic9HWY1qTcVttUARYQH9jpQtTyrzs20=;
 b=dwW/sRNrsZ0UYebXW9sGH9E08g7ekIUGsaQb86Li234P9oRaPn/GmX8H
 7v8EtAILWXE65jw6bYcOKzVJ+VyMktF9p5wSwDWpmuOE2mGkCHVfWiO3n
 5JVIF6YKpR5R8p6SSs+GWTX2NVh5sYevVLnKtEyFjj8G5sm7662ODtD7q
 567YI4EDbdubArRHP1cxyW35Pq7QemoqVulE+TkckVrx9pubs/L18Ns+G
 lQG+9ASUQ1rnzZas8xSpnzV4Z6+3GKJuJ5xXtchy8VVteXAPwA/BiDnEN
 +2bMe29H2HABABmZUMcOhSS6+Br8CrdW+TOBp9BzTroZu/FaZd0pIxGzd w==;
X-CSE-ConnectionGUID: qdq//DKMQpSk32UY6BF2xA==
X-CSE-MsgGUID: 7m0FlY8TRTyae4NE0tJR/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7320519"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7320519"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:47:36 -0800
X-CSE-ConnectionGUID: x/il93qKT7WVhTJFJqqYuQ==
X-CSE-MsgGUID: uDfKMHrMR8GVFvk4ObCyeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; d="scan'208";a="20329635"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 06:47:35 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:47:34 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 06:47:34 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.25) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 06:47:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dxDU423bK+sJAKebQMp0tBMOQkosK7DIC1KRTEL3A+ZKhJFpaLrhnTiOzwDzyovlVXFanEQowmymb2UK7RKeojcOLFI/WjdD/MjBKOs5uWRymRLbArEK/PEpvuRCK3y0gWezPTTe65k2B9Mn49S2e/UiEZuZbQIBkgD/VwqtgYHLkuuFZucwqDFf0v3OLgA+Tfs8sU/kcSVpPBGoCBUu+tlDUkFc5j1adTEjIeWJ4FYasj9Nvs3j9c9Jk4EcJb+kLp2AmK9SRqOAoqJe5fAxzaHJ5d4ywJsgfdvdJAy47dM4v9gsqPn2mRbnWXLFIrd6vqTwxDHujEi7/A1Cc7+QgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ErcbNt95+R0Mic9HWY1qTcVttUARYQH9jpQtTyrzs20=;
 b=jc6R9w1uKBOu6d3pFLRtVJoTVjyJd81rm1KPBs7Z2JbkfWRiloivMeveUeOhsPemqFGr2w6Uj1B+S51dvJNSM1sGBIHfrSK/FAK3Rfhwpvx0I44oyF+zVIHxaKo5iXsAr7O5XBChk3zYBCMfj0RV1uoY6B2nqazzWVbGIsUu6NJi46dNGouHLkWdFMfgs7oVVTTxNL54qt6ckbnBS4HBBItnuFyrCc4/SHC4P2uu00slLUwSnJftA0IuLB/zbsP1U6GRnavGEkpyHB1BSSB1lgyWuix+ArQBVUtN2/LyZtQqR7okYT/UensuVbZVH0/o+qLsXAlUYX2yuMPzshcapg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DM4PR11MB6478.namprd11.prod.outlook.com (2603:10b6:8:89::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 14:47:30 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 14:47:30 +0000
Date: Mon, 28 Dec 2026 15:47:26 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
CC: <igt-dev@lists.freedesktop.org>, Adam Miszczak
 <adam.miszczak@linux.intel.com>, Kamil Konieczny
 <kamil.konieczny@linux.intel.com>, Lukasz Laguna <lukasz.laguna@intel.com>
Subject: Re: [PATCH i-g-t 6/9] tests/intel/xe_sriov_vgpu_profiles: Add VGPU
 profile provisioning test
Message-ID: <20261228144726.szuh5yo4hqxswpgj@intel.com>
References: <20261222105434.1358881-1-marcin.bernatowicz@linux.intel.com>
 <20261222105434.1358881-7-marcin.bernatowicz@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222105434.1358881-7-marcin.bernatowicz@linux.intel.com>
X-ClientProxiedBy: DUZPR01CA0185.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b3::11) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DM4PR11MB6478:EE_
X-MS-Office365-Filtering-Correlation-Id: 5ca39fc1-0356-4ca0-2f71-08df64f17ff1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261022113327099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|56012099006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: qgEPSefU8oGbohLWSQYg6gEoGAr//caUygllW1XBlX5dwfF3Cu02haGCmM533/8btttdmYaPf818OdBW/U7e/JJCam8uhkWyw8C2XqKQDywj9x3G5AomEGdU8M61Rf/jcTVOwzbfd/M3UqbLazU4m+qlXqJ2G64k2nVv0T1OhPKXQAES7F9F3cVFcssu6Usg+LaRoZ9UM6C3lJOiM+NNbvxRt98OHxhnEmY93Dc75Cetir/56FgS2/Gw8PRRUeReWlrnEZuMfHfPF8Ye/nWY5Xf+SvhWxfnoeF45CIub8PeoM/EIj55cVwpjFRZ/pUD9bmds4TrbGL7JuKK8wWv9x2aQIV01lsPjuCAw9cbhjtcBUnqj+Hu31Qj1TnmtqG/S6zlbwZ7JKvZusaRTCxrohu3wPcsb50/fpnKPdBEGC7IrDmMWdkR2Bqr+oY+izbBnpfCb5e7xIMvx+pUiU0NzT5AQ/Z2bRKvXclbKDdH3H7W0XlLb2clYU0oIxOCiY1C9ZpsFT5yAcotFVJxziwBxSXnROrEejksLMdNpcJK7BnRqmFrOHgYRj8A3Juhdf22pn0g2bM0W96Wg2F+iCThJvIoLxxKp7jn+JYxscU78oUCxFrkogH2/75e8EBSceQtxBh6fH/WhNagt1f1cbaQ4sIZt5rNkPpmY9UQ2C6M/Kig=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261022113327099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(56012099006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bWVvYURRSmJWbkU4dFdvSDNXODJNV1dNVWVmRXJSc29lWXhEWHZCbktJUW1G?=
 =?utf-8?B?QWJEUVhyL3FGVTBsOG1yTHZzdk1WNEhZUUkzSFE4ZkNVTjRRTWxvS244aTZL?=
 =?utf-8?B?YnVFYnVOOURZSmd0Z2V0cFlXNTc5eG5MVkV0Mmc1SE82ZVo3QzVMM093Z0w3?=
 =?utf-8?B?UzNZd3VNc2FJak40N2FZelJ2VHdRUFlhNFYyU0paa0wzQm5WOEFwTjlHZytu?=
 =?utf-8?B?eXZCcS85Y3hndHREaUdUL3Q3TmNJUFRJWVFiYzRJM0ZzSHVTdGNmcDBYaE5Z?=
 =?utf-8?B?anVtU0ZkalRLNUVCKzA4L1dhMzRhM2xFcmE3dU9lNjNEWFZnczZyZTdiSE9J?=
 =?utf-8?B?VGN1Qm9zK1VQUW9CeUc3bjhvSWU2MXhONml1eXI3bDhZQnJ5S2xJM3JVWUE5?=
 =?utf-8?B?dlgwelJHU1RsVm51TlZQNzlXNzdCOVdZYVBmZmZCRWt4bEtac0s4b1N2K1hl?=
 =?utf-8?B?N0JIRVNML2w0ci94QkcwU1RKcmRwZjBESmdQUUhNRGhQZm10ZVBldTFpSFkz?=
 =?utf-8?B?VERPajMxUG1KOFUreklqNWNkRVZGeE43ZnZMQ0d4NU9KVTNKeEorbjlHNk1x?=
 =?utf-8?B?KzhMZ25ZTEpJSmpyRFUrV2ZlYThWbkR2LzlBV0dXS1JtR2NyTWtqMTM3WkF5?=
 =?utf-8?B?Z0xPQ0FhMVBmc1dCUnVhWDM4WFg0UG5aZndFZFgzZXBSUXhQaGpPZFBzcnlk?=
 =?utf-8?B?VEVjY0dIOE55R0Q1QVhUVytHUWhhWlIxRHZuc3hucVpBS3QxZWg1emNqejdE?=
 =?utf-8?B?SmRVaGVRanJCbXFJb1ZIN1RrbTRvR0Y2QWpFZGcvUFB1UzZJaGFwYnZwOVNW?=
 =?utf-8?B?M1pWVVI0b054My9UR29Jc1lOYWprSnlPZXZpZG5qWFpLRXVyY0lFYkRtRlNR?=
 =?utf-8?B?MzczQVU1OGh3TDVCL0RvVW1PazFsbWJkenkvdXJPWVpQbktFTmxUR3RNWUVX?=
 =?utf-8?B?akdxZFRJZHlkcWNTOXBNSDdkaTNpUHg1ZnpzYitoS1M4RXNSYXVrWitqUnh6?=
 =?utf-8?B?ekFuREpQV0QrbHEvbmxjTFZhUi9tS1NSTXROdVNUbFhsMU93dktHM3FzV2cr?=
 =?utf-8?B?TjRJME1TMlkrbzdKUWpPcHV5OE16M00yV0s4U2RxNzlndS9idUZQc0dGZkpu?=
 =?utf-8?B?ODM0UzBQN3ZUOC9SVXcwU1Rsb1ZOV1lHV2dYbGthUHRjUXdFUEl2ZVlwYmpJ?=
 =?utf-8?B?cGQ1SEtrTS8xM2Z5eXdIaU5DcTUxN1dhYWwrS2xQYjYxOWZuM08xNWtVbm9u?=
 =?utf-8?B?ckhjSERIc3RzZ21pNDNJWVJSSVRjME94ZHYyUHBkaTRISm5QK0h0RlB1c2FZ?=
 =?utf-8?B?cUU0WllpMkdwaGNsRGRaaTBSQU9qRnJ2WXVvVmRXM0xML0ZYQk9mNWhPNjEw?=
 =?utf-8?B?d002ckU5VnUzRzBRVW1tR0RvYUw1WWJxSlYzUGZmRmI5ZFluVGZGR0JsMEpp?=
 =?utf-8?B?ZlBCZjhMUnVyTytyMmhJbkFyTGE5UmZJNmhDeDhFZVE0QWFydzZjQlg4Ykgv?=
 =?utf-8?B?YTcyVkpVc1pqYUlVTGZjVDhOc0ZGeEZmR2txVmxnYlJ2MUJZSk44UHJVK1F5?=
 =?utf-8?B?RjBReEVrVFBkQmJlaFVSUFFlZEVMWXhHSkg5L3ArMUcwb0JXUTFuVjk3Z1hN?=
 =?utf-8?B?Q1dyZFhYSGI3KzV1cUVyaGdNZ3p1NDMxTmtMeEJ4RkdWMmFaL3pEdC9MMlUx?=
 =?utf-8?B?RHhWcGlsaWtKMkJ4Vmk5VDhaUHJHaml4ZGZoTjhvWFdQbWRlREd2RDlnbjB4?=
 =?utf-8?B?alA5UWVXVVcwbG9PRU1RS0JsQ2lLSE9BUUhhbXVNS3JVNnFkbUxSNFV3Uk9R?=
 =?utf-8?B?RnUvbDlxb0hwdFozdWdWNTZrUVpFTTIySysrN2xUbzBZSWNHYlN0TG5jSVl0?=
 =?utf-8?B?RnE5Nm03YUI3a0FPeSsyQVUyY3hnK2ZJYkFURTN6YWJIR3MycEFkMlJTR09L?=
 =?utf-8?B?aDRqSmkvcU9iVURVbWxxeHluSWt5OHA2WXREdUdSS2d6Q0IxbjRuN1BxclpX?=
 =?utf-8?B?RFFqdU5YUWdpVTJ3LzE3VFQwdnRWV25HQmZsK2FGNGJlWVptWFEwN3pTbW5G?=
 =?utf-8?B?SllsZ2UybXpWQzBtS3Fkd3U1RXhLc00xYmlkYkdvZktZK3diV3IxNEgyaEE3?=
 =?utf-8?B?TWFkckpGVTlUTWp6ZHhqRmZGQW1yMkRQUmtGRzlOTXpjYjdLNnhxaUttTWFm?=
 =?utf-8?B?KzBERjk5T0VRUFV0K0V2K0haK2FGR2JxVEhRTkRWOHZxdlNYSHBRRGM4YzIz?=
 =?utf-8?B?NVd2SE9sVTFlVGU4elNoWjA2WXN6SHNPQVhjQVh2L1Z3cml6Q0VTVHk4dmla?=
 =?utf-8?B?c25VM2tkMmk5MUd2V1M2Y0Rxd1RqcG1RS1VwR1Z4SitPSFhid3gvTllVNEh4?=
 =?utf-8?Q?YVUEkpyhUxHQcvjA=3D?=
X-Exchange-RoutingPolicyChecked: JBigKnxjoePIVObMYiobFdq041PMcF8RVZLLUhhpk51L0lxmLkYHuzrUXbg1UarO5aju30o6bCnMXpWbaf3KRPg74iFIPB8GSicWV3lpG+4iiVx5skMgnqSKvGU+Vwm8nPxD9DwYa3tr3zH87QJNzxqm2GijJY/JQwD53ojO4CbCc6RFv7c4UfKpPDZHdw/umxx8GdsCCwPYLEEpDnSpa+eKJcceftsTz0TgG3OB0Sf8kCPeKutzq3ROI9eCRfQgy/s/Hv8A8LQmMbuQoo3lnfLOqtFPLRVx1vTEKATGajMW6i9I3gf0DTqVJ8kPz2XwB+mxbtcZW3P5mGEOW9kRKA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5ca39fc1-0356-4ca0-2f71-08df64f17ff1
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 14:47:30.8655 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BEF1CGicZtGo3/3eMQOPYxA4MJPIULLrdnz8xXt3hvr14wVmHaVMeupcyKKgXy6Tdhlp7VKJXVvF+h/CDqRxhLcD2QQQnZrc7v3VbNBmNsk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6478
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

Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com> wrote on wto [2026-gru-22 11:54:31 +0100]:
> Add a test that selects a VGPU profile using the provisioning_mode
> attribute and verifies that the VFs are enabled and provisioned as
> defined by the profile: the number of VFs, contexts, doorbells, GGTT and
> VRAM sizes, and the execution quantum, preemption timeout and scheduling
> priority of the VFs and of the PF. After VFs are disabled the test
> verifies that the resources are released, the PF scheduling parameters
> are back to defaults, the mode is back to auto, and that the profile is
> still available.
> 
> The profile sizes are not hardcoded but derived from what the
> auto-provisioning assigns to each VF, to be valid on any platform. The
> test is run for 1 VF, for all the VFs and for a random number of VFs in
> between, and for each number of VFs with --extended. Profiles for more
> than 1 VF also use non-default scheduling parameters.
> 
> Signed-off-by: Marcin Bernatowicz <marcin.bernatowicz@linux.intel.com>
> Cc: Adam Miszczak <adam.miszczak@linux.intel.com>
> Cc: Kamil Konieczny <kamil.konieczny@linux.intel.com>
> Cc: Lukasz Laguna <lukasz.laguna@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> ---
>  tests/intel/xe_sriov_vgpu_profiles.c | 239 ++++++++++++++++++++++++++-
>  1 file changed, 238 insertions(+), 1 deletion(-)
> 
> diff --git a/tests/intel/xe_sriov_vgpu_profiles.c b/tests/intel/xe_sriov_vgpu_profiles.c
> index b965c550c..8fd122f9a 100644
> --- a/tests/intel/xe_sriov_vgpu_profiles.c
> +++ b/tests/intel/xe_sriov_vgpu_profiles.c
> @@ -689,7 +689,218 @@ static void import_profiles_limit(int pf)
>  	assert_profiles(pf, ptrs, XE_VGPU_PROFILES_MAX);
>  }
>  
> -int igt_main()
> +struct vgpu_sizes {
> +	uint64_t ggtt;
> +	uint64_t vram;
> +	uint32_t ctxs;
> +	uint32_t dbs;
> +};
> +
> +/*
> + * Profile sizes that are valid on any platform: take what the auto-provisioning
> + * gives to each of @num_vfs VFs.
> + */
> +static void get_valid_sizes(int pf, unsigned int num_vfs, struct vgpu_sizes *sizes)
> +{
> +	unsigned int gt;
> +
> +	restore_defaults(pf);
> +	*sizes = (struct vgpu_sizes) { .ctxs = UINT32_MAX, .dbs = UINT32_MAX };
> +
> +	igt_sriov_enable_vfs(pf, num_vfs);
> +	xe_for_each_gt(pf, gt) {
> +		uint64_t q;
> +
> +		q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_CONTEXTS, 1, gt);
> +		sizes->ctxs = min_t(uint64_t, sizes->ctxs, q);
> +		q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_DOORBELLS, 1, gt);
> +		sizes->dbs = min_t(uint64_t, sizes->dbs, q);
> +
> +		if (xe_sriov_is_shared_res_provisionable(pf, XE_SRIOV_SHARED_RES_GGTT, gt)) {
> +			q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_GGTT, 1, gt);
> +			sizes->ggtt = sizes->ggtt ? min(sizes->ggtt, q) : q;
> +		}
> +		if (xe_sriov_is_shared_res_provisionable(pf, XE_SRIOV_SHARED_RES_LMEM, gt))
> +			sizes->vram += xe_sriov_pf_get_provisioned_quota(pf,
> +									 XE_SRIOV_SHARED_RES_LMEM,
> +									 1, gt);

I think the VRAM part is wrong on multi-tile devices. The driver splits
the profile VRAM size evenly between tiles (vram_per_tile()):

	per_tile = round_up(total, tile_count * lmtt_align) / tile_count

but auto-provisioning doesn't have to give the same quota on each tile,
since tile 0 usually has less free VRAM because of PF objects. With
q0 < q1 we have:
 - per_tile = (q0 + q1) / 2 > q0, which may not fit on tile 0, so
   selecting a profile that should be "valid on any platform" can fail
   with -ENOSPC,
 - if q0 + q1 is not a multiple of tile_count * lmtt_align (e.g. 126M +
   128M with 2M alignment), the driver rounds up to 128M per tile, while
   profile_quota() below expects 254M / 2 = 127M, so assert_quota() fails.

Taking the minimum per tile fixes both:

	if (xe_sriov_is_shared_res_provisionable(pf, XE_SRIOV_SHARED_RES_LMEM, gt)) {
		q = xe_sriov_pf_get_provisioned_quota(pf, XE_SRIOV_SHARED_RES_LMEM, 1, gt);
		vram_tile = vram_tile ? min(vram_tile, q) : q;
	}
	...
	sizes->vram = vram_tile * xe_tiles_count(pf);

Since q is already LMTT aligned, the total divides evenly and the plain
division in profile_quota() matches what the driver provisions.

> +	}
> +	igt_sriov_disable_vfs(pf);
> +	restore_defaults(pf);
> +
> +	igt_debug("%u VFs: ggtt=%" PRIu64 " vram=%" PRIu64 " ctxs=%u dbs=%u\n",
> +		  num_vfs, sizes->ggtt, sizes->vram, sizes->ctxs, sizes->dbs);
> +	igt_require(sizes->ggtt && sizes->ctxs);
> +}
> +
> +static void init_provision_def(int pf, struct xe_vgpu_profile_def *def, const char *name,
> +			       unsigned int num_vfs, bool distinct_pf_and_prio)
> +{
> +	struct vgpu_sizes sizes;
> +
> +	get_valid_sizes(pf, num_vfs, &sizes);
> +	init_def(def, name, num_vfs);
> +	def->vf.ggtt_size = sizes.ggtt;
> +	def->vf.vram_size = sizes.vram;
> +	def->vf.num_ctxs = sizes.ctxs;
> +	def->vf.num_dbs = sizes.dbs;
> +	if (distinct_pf_and_prio) {
> +		def->pf.eq = 20;
> +		def->pf.pt = 20000;
> +		def->vf.eq = 10;
> +		def->vf.pt = 10000;
> +		def->vf.priority = XE_SRIOV_SCHED_PRIORITY_NORMAL;

The PF priority stays LOW in all profiles, although the driver allows
HIGH for the PF (only VFs are limited to LOW/NORMAL), and it's applied
after pf_bulk_apply_priority(), so the order matters. Could we set
def->pf.priority = XE_SRIOV_SCHED_PRIORITY_HIGH here? Then
assert_profile_released() also checks that it goes back to LOW.


> +	}
> +}
> +
> +static void import_def(int pf, const struct xe_vgpu_profile_def *defs, unsigned int n)
> +{
> +	struct xe_vgpu_blob blob;
> +
> +	xe_vgpu_blob_init(&blob);
> +	xe_vgpu_blob_add_version(&blob, XE_VGPU_BLOB_VERSION_MAJOR, XE_VGPU_BLOB_VERSION_MINOR);
> +	for (unsigned int i = 0; i < n; i++)
> +		xe_vgpu_blob_add_profile(&blob, &defs[i]);
> +	xe_sriov_pf_vgpu_profiles_import_blob(pf, &blob, true);
> +	xe_vgpu_blob_fini(&blob);
> +}
> +
> +static void assert_sched_priority(int pf, unsigned int vf_num, enum xe_sriov_sched_priority want)
> +{
> +	unsigned int mask;
> +
> +	if (!xe_sriov_admin_is_present(pf))
> +		return;
> +
> +	igt_assert_eq(xe_sriov_admin_get_sched_priority(pf, vf_num, &mask), want);
> +}
> +
> +static void assert_quota(int pf, enum xe_sriov_shared_res res, unsigned int vf,
> +			 unsigned int gt, uint64_t expected)
> +{
> +	igt_assert_eq_u64(xe_sriov_pf_get_provisioned_quota(pf, res, vf, gt), expected);
> +}
> +
> +/* the quota of the shared resource that VF gets when the profile is applied */
> +static uint64_t profile_quota(int pf, const struct xe_vgpu_profile_def *def,
> +			      enum xe_sriov_shared_res res)
> +{
> +	switch (res) {
> +	case XE_SRIOV_SHARED_RES_CONTEXTS:
> +		return def->vf.num_ctxs;
> +	case XE_SRIOV_SHARED_RES_DOORBELLS:
> +		return def->vf.num_dbs;
> +	case XE_SRIOV_SHARED_RES_GGTT:
> +		return def->vf.ggtt_size;
> +	case XE_SRIOV_SHARED_RES_LMEM:
> +		/* the profile VRAM size is the total size, split between tiles */
> +		return def->vf.vram_size / xe_tiles_count(pf);

With the change above this is fine. But it doesn't round up like the
driver does, so maybe a comment saying that it relies on vram_size being
a multiple of tiles * LMTT alignment.

> +	}
> +
> +	igt_assert(0);
> +	return 0;
> +}
> +
> +static void assert_profile_applied(int pf, const struct xe_vgpu_profile_def *def)
> +{
> +	enum xe_sriov_shared_res res;
> +	unsigned int gt;
> +
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), def->num_vfs);
> +	assert_mode(pf, def->name);
> +
> +	xe_for_each_gt(pf, gt) {
> +		igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, 0, gt), def->pf.eq);
> +		igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, 0, gt), def->pf.pt);
> +	}
> +	assert_sched_priority(pf, 0, def->pf.priority);
> +
> +	for_each_sriov_enabled_vf(pf, vf) {
> +		xe_for_each_gt(pf, gt) {
> +			xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
> +				if (res == XE_SRIOV_SHARED_RES_DOORBELLS && !def->vf.num_dbs)
> +					continue;
> +				assert_quota(pf, res, vf, gt, profile_quota(pf, def, res));

Why skip the doorbells when num_dbs == 0? The profile still has the
NUM_DOORBELLS KLV (= 0) and VFs are unprovisioned before the profile is
applied, so I'd expect the quota to be 0 here, and checking it would
catch leftover doorbells. If there is a reason for the skip, please add a
comment.



> +			}
> +			igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, vf, gt), def->vf.eq);
> +			igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, vf, gt), def->vf.pt);
> +		}
> +		assert_sched_priority(pf, vf, def->vf.priority);
> +	}
> +}
> +
> +static void assert_profile_released(int pf, const struct xe_vgpu_profile_def *def)
> +{
> +	struct xe_sriov_provisioned_range *ranges;
> +	enum xe_sriov_shared_res res;
> +	unsigned int gt;
> +
> +	igt_assert_eq(igt_sriov_get_enabled_vfs(pf), 0);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +	/* VGPU profiles are kept, only VFs configuration goes away */
> +	igt_assert(xe_sriov_pf_vgpu_profile_exists(pf, def->name));
> +
> +	xe_for_each_gt(pf, gt) {
> +		xe_sriov_for_each_provisionable_shared_res(res, pf, gt) {
> +			igt_assert_eq(xe_sriov_pf_debugfs_read_check_ranges(pf, res, gt,
> +									    &ranges, 0), 0);
> +		}
> +		/* PF scheduling parameters are back to defaults */
> +		igt_assert_eq(xe_sriov_get_exec_quantum_ms(pf, 0, gt), 0);
> +		igt_assert_eq(xe_sriov_get_preempt_timeout_us(pf, 0, gt), 0);
> +	}
> +	assert_sched_priority(pf, 0, XE_SRIOV_SCHED_PRIORITY_LOW);


Only the PF is checked here. The VFs EQ/PT (1..def->num_vfs) aren't, even
though the profile set them to non-default values. It's cheap to add.

Also a more general question about the scope: the fixture disables
autoprobe for the whole binary, so no subtest checks that a VF
provisioned from a profile can actually probe the xe driver (GuC
handshake, reading the GGTT/LMEM config). Maybe a single subtest with
igt_sriov_bind_vf_drm_driver() on PROFILE_1VF would be worth it, even if
only in the extended scope?

Thanks,
Piotr

> +}
> +
> +/**
> + * SUBTEST: provision-profile
> + * Description: Verify that selecting a VGPU profile enables VFs provisioned
> + *		as defined by the profile, and that disabling VFs releases them
> + */
> +static void provision_profile(int pf, unsigned int num_vfs)
> +{
> +	struct xe_vgpu_profile_def def;
> +	char name[XE_VGPU_KLV_NAME_MAX_CHARS + 1];
> +
> +	reset_state(pf);
> +
> +	snprintf(name, sizeof(name), "igt_vgpu_%u", num_vfs);
> +	/* profiles for many VFs also use non-default PF and VFs scheduling parameters */
> +	init_provision_def(pf, &def, name, num_vfs, num_vfs > 1);
> +	import_def(pf, &def, 1);
> +	assert_mode(pf, XE_SRIOV_PF_MODE_AUTO);
> +
> +	xe_sriov_pf_provisioning_mode_set(pf, def.name);
> +	assert_profile_applied(pf, &def);
> +
> +	igt_sriov_disable_vfs(pf);
> +	assert_profile_released(pf, &def);
> +}
> +
> +static bool extended_scope;
> +
> +static int opts_handler(int opt, int opt_index, void *data)
> +{
> +	switch (opt) {
> +	case 'e':
> +		extended_scope = true;
> +		break;
> +	default:
> +		return IGT_OPT_HANDLER_ERROR;
> +	}
> +
> +	return IGT_OPT_HANDLER_SUCCESS;
> +}
> +
> +static const struct option long_opts[] = {
> +	{ .name = "extended", .has_arg = false, .val = 'e', },
> +	{}
> +};
> +
> +static const char help_str[] =
> +	"  --extended\tRun the extended test scope\n";
> +
> +int igt_main_args("", long_opts, help_str, opts_handler, NULL)
>  {
>  	bool autoprobe;
>  	int pf;
> @@ -773,6 +984,32 @@ int igt_main()
>  	igt_subtest("import-profiles-limit")
>  		import_profiles_limit(pf);
>  
> +	igt_describe("Verify that selecting a VGPU profile enables VFs provisioned as defined by the "
> +		     "profile, and that disabling VFs releases them");
> +	igt_subtest_with_dynamic("provision-profile") {
> +		unsigned int total_vfs = igt_sriov_get_total_vfs(pf);
> +
> +		if (extended_scope) {
> +			for_each_sriov_num_vfs(pf, num_vfs)
> +				igt_dynamic_f("numvfs-%u", num_vfs)
> +					provision_profile(pf, num_vfs);
> +		} else {
> +			/* the smallest and the biggest number of VFs, and one in between */
> +			igt_dynamic("numvfs-1")
> +				provision_profile(pf, 1);
> +
> +			if (total_vfs > 1)
> +				igt_dynamic("numvfs-all")
> +					provision_profile(pf, total_vfs);
> +
> +			for_random_sriov_vf_in_range(pf, 2, total_vfs - 1, num_vfs)
> +				igt_dynamic("numvfs-random") {
> +					igt_debug("numvfs=%u\n", num_vfs);
> +					provision_profile(pf, num_vfs);
> +				}
> +		}
> +	}
> +
>  	igt_fixture() {
>  		restore_defaults(pf);
>  		if (autoprobe)
> -- 
> 2.53.0
> 

-- 
