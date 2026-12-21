Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0ACA606A31A
	for <igt-dev@archiver.kernel.org>; Mon, 21 Dec 2026 14:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nud7Ph5t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7268010F6FE;
	Mon, 21 Dec 2026 14:56:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A699C10F70A
 for <igt-dev@lists.freedesktop.org>; Mon, 21 Dec 2026 14:55:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797864927; x=1829400927;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=yPOnBVyp/TRKHT27qgIjV6nKkrk5nNmwtEmErd/PxIU=;
 b=nud7Ph5tCdxLSyP/ywbqaxnSmytKUBsLu5JZ8f9JQBEOoSqdnPizZWaQ
 35lF6z71gS+BC+fdzomKROdNZdvE52HAF+Tqa74fejpHFIZvjDECt1AP+
 FxtdRoSxbw1S/z2NhKTIA0BNAxWRH6Qi9g9tChN561WxfqaG8x9iLH1IT
 4fzUptMBFRdeF6Gw/2FXe9FX8dnXo9YnnH2p4mNusMy+45yUu63NtP6rX
 4+4fMw3FgA4W06Tjx/jnDE4xaX4pZAjensKlqJCEpdelzyOzOauqm778N
 0CORTUx793hnAdtnRJa7W/klAI9C9MgFMPiBr6VRdaPCENv1vF9rp2Sr7 g==;
X-CSE-ConnectionGUID: HzU3NAtpToW06Yifo/8+FA==
X-CSE-MsgGUID: Nnen4WRJRXa08QAXR1KqJw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6918239"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6918239"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:55:27 -0800
X-CSE-ConnectionGUID: vmGQpTn2RnSZX0A8NdDQlA==
X-CSE-MsgGUID: xd9Rqq3DTIK3N1XWNgFFNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19299770"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:55:27 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:55:25 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:55:25 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.1) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:55:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ArsUUmqTaeo6ZB59jQW+iNwL5Ube/vWicAAsZNlRo7PHoI/gTaqbnlFzLG2/huIbfIjGjpdRDNC+tJCvD60RoDaxmVYzBdBoRTZN6rzy93s7VVBrY9uPDu0tIEdMnpNkOaTi0CnO4L40kxJmtZQNY261P2uD+r8AkSLztZJnycKz37rSCoHXjseKoxXJSWa9YuNd/cCXdHZ0qKRa3gujl+9N9IWhnkG5HeW7AGgbz2neeaydwPqTCeWDMmo563pG5cbF+YdCIUnsUw02mDxi0AnpUxHTtJlIoGgrzXN3brlh+04r3InpgHXmH3hCYbYYRDl82wY2srFtd4g3xy7Erw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yPOnBVyp/TRKHT27qgIjV6nKkrk5nNmwtEmErd/PxIU=;
 b=aIFC+L5SmEk+bqE2bnP6jp+34j7D1Far34656eOxaawy5CfTP4+/WZMmZkixGhb6vhNTmaSTlGAbpz9VAdOm41ZieFyQwPxRimkt/eZCus5DlTbgwFvbjeW1fq7h22U13+IIOtxRxdCyZTor9oYASoftD0OjezTHKi06vSZ9I3Wwkyq7kzCoHL7arJo3hUFFRFDw+A668gNeo2jAloKo5dCu41DwI3a/VoGVyl1lAGDLLQOw2ZXoRLP+jy5Yk0DlZz8RzpwOlJMMpQiDsxvUnYLEalNevOwIsA2J5Z9qmb/OQ0fx23jgvO0W6hg4lq/AMGzuD1O/KBN4epIk3Jrg9Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PR11MB268310.namprd11.prod.outlook.com (2603:10b6:8:53e::5)
 by BN7PR11MB228202.namprd11.prod.outlook.com (2603:10b6:406:84::26)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 14:55:22 +0000
Received: from DS4PR11MB268310.namprd11.prod.outlook.com
 ([fe80::aeab:d41:891d:2fd2]) by DS4PR11MB268310.namprd11.prod.outlook.com
 ([fe80::aeab:d41:891d:2fd2%3]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 14:55:21 +0000
Date: Mon, 21 Dec 2026 15:55:15 +0100
From: Jan Maslak <jan.maslak@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <igt-dev@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: Re: [PATCH i-g-t v2] tests/intel/xe_create: add
 create-big-bo-interruptible subtest
Message-ID: <ayk90zRv2JEd-faW@ART-DEV-395>
References: <20261216155152.511393-2-matthew.auld@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216155152.511393-2-matthew.auld@intel.com>
X-ClientProxiedBy: TLZP290CA0013.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::6)
 To DS4PR11MB268310.namprd11.prod.outlook.com
 (2603:10b6:8:53e::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PR11MB268310:EE_|BN7PR11MB228202:EE_
X-MS-Office365-Filtering-Correlation-Id: 60ece1b3-3907-4381-d8a1-08df5f726fd9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|56012099006|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261009223027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: J5+ZuTJ4TMiD+xpXTkepPEre6wInHD/m5Tgbl2KA0FIvb37Dkn4POvmR23w5yF+IrkKN06WwPMneWnqEMnfBKEVB4+SUEJCQXkgSTIr0GBtKmwsRi4Dhw+Ob7dvhkzP+fwgQzxYEVfNaqpgckscPDLQlu3Ue3YCTxuGfSK8almljS33aqoy6ejjd6J/8Sicj1oV6bumumWo3Xqu1/nvUKlebXD2DzNhywbN076FVWZDSCvJJQdXyeH+lVQWlTYojxTtUbaFy9ASnVK9/OpSKtBC90kwAWnr9sgCAOEJESpokU8idyCLZt0izbRPXFXzRqxNMOTwx/zV9XicENBafGWCky49N30fuc8UOsPfBJkoE+Evb7zluQlWewdVa+MxTmdK/MUr0XISo9g50CUUdAfrrDXws66Nr48EaoW5z0Wjx7okmp87DkiiS+hrtAolWIe6zqHX/nKDc/Spr6PycGQ69BPIK/FpRLuUqc+iDdGuz5MCTVsM3nmpHcbF7IX6i/ZNyCBIdnXVSk5mwT1gHe0YEuCl6ctrGXEcYO0oVoDYKIf+zotp02tAjvLPdryLLIJJ2YQud8Y8LrEbo0NexQDiOhQR+vKEA8EiLzoaP2XUrHUjtylcmkdn/sFoPvr3U
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB268310.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(56012099006)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261009223027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Y0OSffspl0WmV8p4A0nAsneltjblE3CU5Hj8UwwX501LUoftLz/9InAxyk1c?=
 =?us-ascii?Q?44QMW1eTqPKlhalRVTmCHA21E071MR87dU+Pch/tD1/+ky9sZrbPUgSN8RaF?=
 =?us-ascii?Q?drHdzvxR2f/wu6oRFXcpt5ohjlrOsqjrVsVUSP3meXvfG6Pp+P3VSNMn0Zbm?=
 =?us-ascii?Q?Kw2v56aRx7mPIe/cUadF+K44apCugPjfywPSYwjIr3C9JT14wN6kKMy7VAAr?=
 =?us-ascii?Q?MaFdHcHrkLO9ga59KPMukZ4H2p2XqYEHBjhFknTG4lPAi/3FiksFFDKyrKJu?=
 =?us-ascii?Q?RSb+ohIFX2R9FjNATQHgZzMEnIRnHBCcaRE5p3I1maqlHPR6Gr92Z5ZumCKd?=
 =?us-ascii?Q?FlLwEVXQKLV2CZF6qBQ/+CvBSY633Ejap6sPJtLQuYBgTm83QppiKebdsPSd?=
 =?us-ascii?Q?k3OB7T3hpuRqdSPQdJSsEN+kof93dg6xssPW65OHJoA9JznZVPmKfOF2aPXN?=
 =?us-ascii?Q?Vv8oi9KfV7VkZJPSnY0OL6dTBl/VIX81UjpBp39RwFw79QZQlHpN6iR15rdf?=
 =?us-ascii?Q?h+9tlegga6xj6Q0vx3vcn0COt7+1K0g1W/i2mm0zbqp2pFWrF7xbZEwt55F/?=
 =?us-ascii?Q?PusvcppMUCXA4AiBurhrNYrdX3khnbvdKw0DtPLo2qqh+m2l46RIEUnyMEFx?=
 =?us-ascii?Q?ocNkgrLKhwVfU5PT+klkmfMfEtkok/qX7Y0cdY5MPnn3+63qsxaxnvFt1YAR?=
 =?us-ascii?Q?sXnBPV4NJi4LNL24OxT5uaXAzSVLMY/UgWV56A5GzAm5tEjSSDdC1CjIoUtW?=
 =?us-ascii?Q?GFU2UMOmlxeOLFHzGB+O8RSPjuDvzgFMI0CrclncqDf4zlq/SRd3+TUCp61T?=
 =?us-ascii?Q?v2dYvdpXZ0ZGQOzv/Y3sOxRSXhN0lSNu0BjCB0AOK1JWkljDHtnx72NJ5WR4?=
 =?us-ascii?Q?GareyILlMlKrpycV85R6QftH5NkHMi6/Is020evlq0MysujAA4xu7rqE+Fal?=
 =?us-ascii?Q?XuemQKg6aUmbOj7sYTquAMQGg9hownC99bg6x4KKJRlG+Z6dY4EnJQEGre4J?=
 =?us-ascii?Q?iwkcRZrcYOKjnJOZWnbtLEDejrjJPU8lPY0Nl/oqXE1V0KBWLkrvR8fd8fmN?=
 =?us-ascii?Q?3FJ32BhWSjhtb+2F3JioO3kVA8kApjpEiK5hFTAj+scHSoY6syiUPIP7K7aT?=
 =?us-ascii?Q?wU/wi26Fb/0NCq0qs8hfTl/qptkqJt7YeDZ0hnh8tNt8LXZNU8qhCwH6mgez?=
 =?us-ascii?Q?YYp3Xi/ik3BUO6TOQPaprSeaf518ERxJDSoXANZHzXxtmUt8yoTZrIHjjFov?=
 =?us-ascii?Q?x5Lshgoz5fgqG6kIW4O9kLzssFBsNzzwd6rKspn1tXt/zuLKa7x/OFN50aCn?=
 =?us-ascii?Q?7mUhC+zychQ7yWLW2AXryRaRcOE9CTdUvK4/ZlaQ1/3k6Pmx5bZ6Jm6HILU1?=
 =?us-ascii?Q?coT8TLQ6zMF5b/OQm/2JK2IPqCK6piLcU2ubcdXOf47WTeu8L/lvriSft5Bl?=
 =?us-ascii?Q?GfTtaJdEO2f6Tc4PF1FUOvjQSr4lOstkV2TLqCoq6LXwT+iVMw3V1iWpA7Cl?=
 =?us-ascii?Q?Iwi5AjHuVd1TzHOanpwbp2q+11LugeY8CspqLyJxca0WKwrpgpxCpnxKNb9t?=
 =?us-ascii?Q?d8NQIGUJh4OL5HfMXYtLYjRjmfHynkUOJpTtmdY2nc+fwFJm8Og32L4xfgNF?=
 =?us-ascii?Q?24kuERMJUHbLfQtQNmwJxXA4XlapXx1STV0BqXy8jrJacA6c2GLy3WKqvYv1?=
 =?us-ascii?Q?EVG7n9i2Vg/rp36mC1/jalGzBifSrbnOlUeoYi9u7D/cDHeYeytHQ4U/ogDm?=
 =?us-ascii?Q?/9I6FlH5Ew=3D=3D?=
X-Exchange-RoutingPolicyChecked: eq7SLbsKo0lDjEjYCkBGrKHguB3HjCvpQNvege23S6V6Ki8jQB7Fyy/1iDZudF0GTdjdbSOv0Wt4RDtVlYOj//vF+GzN1mKD7gzDpIMUYxpoGSsrqEpKi1OLTcA9JXCU7CHIgf8lKKfuL8UCcbDSGKZGbdgx3MpMWqSWZU+F+Ci9RQmA/LuAgRgokmqBGzxKUVKhCM+Ly2r5eUqCCtx0Z/nk3EJm5Tdzof3zia/agqsd0KD/Zi22qxzDqmnIXXrrDWzVOczs+1yGPB2C2/PAwJV4xI4uGn4hZVfotWFixzRlKCSD2kAo5b2Ud19ImtaJVSwJoxMoDQIrS8hsAIndrA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 60ece1b3-3907-4381-d8a1-08df5f726fd9
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB268310.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:55:21.8547 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: neNwWkxZUU9AxL8QdNjuCSI0EzKE4f1HyzyoeGqX2MD1y123IGAI0XyAaglrmiFESz19uU1+qJiBsKs9JYe/NQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PR11MB228202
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 03:51:53PM +0000, Matthew Auld wrote:
> Add a create-big-bo-interruptible subtest that wraps large BO
> creation and CPU mmap verification in igt_fork_signal_helper() /
> igt_stop_signal_helper() (500 Hz continuous signal interruption) and
> also supports non-VRAM (iGPU) platforms using a 512 MiB system memory BO
> (roughly matching bug report).
> 
> When a large BO creation overflows the migration batchbuffer
> suballocation pool (gt->usm.bb_pool), an interruptible suballocator wait
> aborts xe_migrate_clear() with -ERESTARTSYS, synchronously drains all
> in-flight migration jobs at err_sync:, and restarts
> DRM_IOCTL_XE_GEM_CREATE from scratch, livelocking under periodic signals
> such as Xorg's SIGALRM smart-scheduler.
> 
> Current working theory for user reported bug. Running this locally, it
> does indeed run forever on BMG. Patching the intr wait on kernel side,
> fixes it.
> 
> KMD fix: https://patchwork.freedesktop.org/series/177249/
> 
> v2 (Jan):
>   - Use xe_bo_create_caching() with DRM_XE_GEM_CPU_CACHING_WC so
>     system-memory BOs also exercise CCS clearing via xe_migrate_clear()
>     on iGPU (e.g. LNL).
>   - Move igt_fork_signal_helper() / igt_stop_signal_helper() into
>     setup/teardown fixtures around an igt_subtest_group() so a failed
>     dynamic subtest does not leave the signal helper running.
> 
> Assisted-by: LLM
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9644
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
 
LGTM,
Reviewed-by: Jan Maslak <jan.maslak@intel.com>
