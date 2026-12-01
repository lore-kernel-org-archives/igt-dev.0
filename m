Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD06606A320
	for <igt-dev@archiver.kernel.org>; Tue,  1 Dec 2026 16:36:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aWKfd3+r
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CEC0910FAA7;
	Tue,  1 Dec 2026 16:36:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D80E710E97E
 for <igt-dev@lists.freedesktop.org>; Tue,  1 Dec 2026 16:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796142902; x=1827678902;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=36+4n3DzETbK7hl7GlwkZaiixDR0OASkGTImOZMioBQ=;
 b=aWKfd3+r8X91ADQd7OGARW6nycF87rfbTaOEcGXB31JFv8+Hzz4w4Gvs
 NeWyxlIB0azWAIwi5/JhfPkbw72nbZEmv+U45fT6WQCO0UabwRabEu2p1
 w04emMqiY5ELB4Q//2rtl+pTg0bs4NymVbGqwAxYHqBJPZYVVa7aLFtCD
 lcTzhidTOvnbvhRHr6+1Nf9xRMwhU+ny4htCAyfsDWY2hv5z0GlpzIxip
 g/AegBND0TxTGkmlqG20oWeRHOPcKaiBBOsArasZpH/WpAy0yV3b1lzv+
 cyFP9UtTbYWOzAZD9OSMWPfo/CsuVN1fBKLcrAKMhgT9xxBXa8ubFA0/8 A==;
X-CSE-ConnectionGUID: F+ttuzAfRKi/Eflz0MyuQQ==
X-CSE-MsgGUID: U8WWanfUT22MoJufvp7zkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4934015"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4934015"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:35:01 -0800
X-CSE-ConnectionGUID: KgqnA/IjRcuLSktKagJ1BA==
X-CSE-MsgGUID: HVcoMnuVQluYDHsB/WMpbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13131173"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:35:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:35:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:35:00 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:35:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lUSJpt+AcdQZH6SrRmtP2jIxVuAQ/TvAR4iKP+lLWvlqwXMJJfh54izx0juhgwd1w47aDTaB2euW6y+fadoY0ORZv9bhj/k+duTHozn2CHMjnAzpLQVjpmXhyo0aA942FHJrsWYWQiUBkuWbwMnlXPsYya1HQMQ91sHC/eROTdmZa6NkPQbboyyeQr70cG/XtXGMBa5l4LMH0A21gjcrxKigmIlSP9SYk9zwe3S1mDIbXQVP4yxCZC0ak4RDC9ib6Kkz9ZZCX5pSetwLzSYnRSTEBo4zmf2gcwByUWPRCiQ3m6htCnEhl1PfFxGAJ1PZ2Xk/5xpF4Iq9oyd8uN/sOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=36+4n3DzETbK7hl7GlwkZaiixDR0OASkGTImOZMioBQ=;
 b=jvQdfqgE+eHFL7V/rq/jQx3yUnK2eKUX0HWh2jOxUp4ekgj4zz3vRBwEjCBlsh+H1vSdoArdnaHVkbH85Gt1l3r9Rvea77wVLip5VI4Hqi2N6A7SIFIDRTqSqaDllnm94TkRu69Lqgug/PiMQ/xVqy9wTNQi6JwA7fPOA4W54/QEsAaIgR6pMDMrbG4fZuyLsDN3Rm6XUJrrwWOOwhC7IO8Y8P+31ux7gAasf8UI789NzMMrEhoX5bflTLbE6d/Ox890O4SpaV88KwKXhX3qbSS0ph+jnaQHAKQmXszKYlCsDCv5pQS5MT3FFWXBqfnTa24Brcdb0rs5J+ERa00tHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA1PR11MB8223.namprd11.prod.outlook.com (2603:10b6:208:450::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:34:58 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:34:58 +0000
Date: Tue, 1 Dec 2026 11:34:55 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Michael J. Ruhl" <michael.j.ruhl@intel.com>
CC: <igt-dev@lists.freedesktop.org>, <frank.scarbrough@intel.com>,
 <david.e.box@linux.intel.com>
Subject: Re: [PATCH i-g-t v3 0/2] Support PMT for BMG and CRI devices
Message-ID: <aw73L2XPy9bT-55_@intel.com>
References: <20261130232532.1921503-4-michael.j.ruhl@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130232532.1921503-4-michael.j.ruhl@intel.com>
X-ClientProxiedBy: SJ0PR05CA0105.namprd05.prod.outlook.com
 (2603:10b6:a03:334::20) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA1PR11MB8223:EE_
X-MS-Office365-Filtering-Correlation-Id: 14548f30-1f54-45d3-f6e6-08df4fc909c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261021121427099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: EzUSH8eXlGilLP76AjmyPp4RGIl67RzdHelIlHqWUE+bdI2DPPGn5EhDJ/D27ht4j6fJR5qIljeypSVsC3VfkqM/nz4hYIMTxltrbeo7jImVMi9psMh8tzIVyou6kUvnNoV87c/bWY0wx+4bYVUfIDqfR/WcQDc0QbgQ6EgrSNVlhuCyoOA8l0BW4EWxrJVSkId4VHQnGdCPDnv+mcIBB23EA30IyN8QOa1c9Ue7U6gn8eHx7sktweWf5cs8ruEeLDqkWO7BMvhV+X+vTlm/jUkqxb7IbjijyuTZeEh2kmID6Puqy7Q2zSVc2mO/oHgWkKUPeRAHBbvurLK9pi5GqiFCUC7jvIAyuxg8ETbDnGWIFiRPzv08X2LHZaYEH7gNbpdlBl9fPiy5xUmrL41qq55zgoY3+qN4M8ebF/A66Z0jkzqOpxj/8CX/DpT4IlqrZQRIdTwrTblnwWgNe1GWNvykJwDgyQ+IJbb7Gj2YSc/oluzMA5X4QcVEQ/4Ho1lcw5mnrAEb7DMXbA5kztC67bFRH54wBIPiRD9fK1bBlkU50y1XDrg/9Rux5dUb1Z97Sh3XuNCP9B7EF0m6BqC4A9q7fp9Vsqg4igQDnZQ4kOzJU0Mh2QzhRZJ9IGtdmQyzvHiqlvxJ0YPguDMo9kFxddgSC61TxI58tTHEGt/MYac=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261021121427099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?rGgE5HtueEiLv+TtLU0vBAOyMjpYjHUVmWH1WZvIyXyp7WufHEnqohNbBR0u?=
 =?us-ascii?Q?Ojp6KbmWg0asz4sVmtjYcujX2N2Hqqp3yzbnxhcTDX5c6FZofcraTfgKwa//?=
 =?us-ascii?Q?Mt9gSkDXrE++IT0goyqmxu3Yt21HPvypdPC2byFzbyf5/pyfKn6MCrsiCufo?=
 =?us-ascii?Q?QqVxFHvcTpSyS96XW9QDBZHR8RSYg9VC4CqO6uU0rfL0LSX/RQpj7JYgVBc1?=
 =?us-ascii?Q?BziVuGKejIAPaxmRaNM5OA7aZpqQOXlZXukOohNyAm/ALSctA77m/bvIS0KA?=
 =?us-ascii?Q?GySX8yq3l24E0sxwS4t+m2TVyUoUeWCBhQ28prQp79a02d32JvReE/1yXL12?=
 =?us-ascii?Q?3dgLQ2AuZo2I0hBWz7BnBlIP0mpFu0N/PABVPOoNt9cZPLFcChDy+rQF+NpP?=
 =?us-ascii?Q?7HMh65cADqABRbj1ztt3NifD2ArcKMuB01NqpVPvF44eqlov1zj/0TFIdjcx?=
 =?us-ascii?Q?rWg1M4SKZRVq93FuO4AtLpe+m9vDLIzSzelgUasWjFtVigGSP1t+53Q7z7aN?=
 =?us-ascii?Q?Jc+bk/kkjkhonEM8eE7TII8VQdmNqvSMAEon+o4uuoL7iFG6n2VljQ0TLJU2?=
 =?us-ascii?Q?7Ff5MPcShdZ89d+PGSSYqlZLBhhJ5yU6cYXK/U22ofy3mlA4xd+YDpk/X0J5?=
 =?us-ascii?Q?cXKAjGakCNpGO1Eb3Cl4Hae97phbkJsq+oZVbEz85V1twdWrDdStdlOZnNwN?=
 =?us-ascii?Q?1Lw8iJ91kTuT/IqhI91XXVUGvroH17bgardjEgtzkGehqDBMHUD3n1GHRz65?=
 =?us-ascii?Q?x7VCjLH2bBzulonNPJSVzQn07siKT2A63bWoKaKSkyseN9PtqgGNGyjUUFmI?=
 =?us-ascii?Q?9uDRVtpSy9wXh5v9Y/Lt3vbAO4c7H+WWfHd+GCBx7y067oJnsID9gDfkMAT+?=
 =?us-ascii?Q?Bht7+1izU1C+rJNwVc0M/tn4U4BvZN9cDfnBd9/eBZUs9qbsSu9JUSt6g5ZQ?=
 =?us-ascii?Q?P3QRoq0J7S8yQQuNktz/ZvXdrH2j2C7DbU1oNc2LUc2WoKsQxCNPBYQslAaJ?=
 =?us-ascii?Q?D+ADwE7UJLDtHgJh7yVybCMle8QKA7RRDH4prOA894H3LsdDvUm6KsOq8n1A?=
 =?us-ascii?Q?8oV78Ww1ubu5DHJChwBFLlIwiR2m1qUypfrPrkC23O4xA4sHS9UIggI4f+zT?=
 =?us-ascii?Q?kf20HdaSK3IgkW782jNjRmP9NB3jXspJizCzmOu8gh/20nC25hf2COMPfWMa?=
 =?us-ascii?Q?8yjqD7gT8WA40uDdUkGxFqAoInws8VZHXh3fctLLcG0AuRN0O/D1PG+Ufp/L?=
 =?us-ascii?Q?2yAls+HZtzWzRi/XAKz0/2DLV18p/UBOiuLXFm+xJOR9U2KN5th1E1Frl8Wk?=
 =?us-ascii?Q?ylyHfu6aGst9tN3cwCWRcnpj2cbD+f65wt+9hJhCjq9WolBZL/tPBC6VS9y4?=
 =?us-ascii?Q?ceRTxvAxz3IzyD1NGrqNEmbAcIUDKoOgdi1bRz+Ge0ZnFh3O743wTbZ+f2P3?=
 =?us-ascii?Q?1YfPQsU+eva0g/4PHnUYsANnoJ4qmVjsxTGva5t3UU5+YP7boxgbXACa+ZmL?=
 =?us-ascii?Q?lOvctVw/7ef8v8tTF0vq0hlUVXEnZFe2j3mzir1U1kAfPgSOEaZCUXbnm92/?=
 =?us-ascii?Q?thAPIsf9WlKXo9SZvi0fIjT+c7l3fTzmDgDidPCZzg57IDyYwHest2kzDg2L?=
 =?us-ascii?Q?0DMFGPUbEWffajmpRMOxhFP6ASobYDduTxND6BSZyZ7XvzNDUtCYRe+Ew0fp?=
 =?us-ascii?Q?yZosXGaZ98o/mbqk7Dis4NtcPZvIqe2UH1RKbeod1kDF8KmqJJJfm3Ocu2a5?=
 =?us-ascii?Q?wiqUuDS8kQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: aG7nx8JZPjQWTU2qCn63PAjoC+O+8f+U4My7xXJbXETRs/oiQSFOqwZV4Qi+Dfh2x5zUcY3l9Va7HsHdo6baJ5WBIspCsXY69UjchDVUUGdWOtVQrGQipCL3KKsuMWAPQSxJPjuh333m3XpJuCV8VP0WGTEUljVU6WTjEykYmoa/jn6x9M7X1frsV9HkQ4FofLBDf3Pk6CxiZSP5ei1yeAWuQd923jE0E+x3dnFKzQkR6Xi2Dzg8zWdLOt1c5YArtigNUZX2LmRB5QVEf42+KL58FKrip547Pmd1cAQCA52wH2PCB8UxMm84o2wLHcyw5qRq5nswBG2RlfGCsCzGCQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 14548f30-1f54-45d3-f6e6-08df4fc909c0
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:34:58.3448 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WwaLkPWOXzuK4htbHBU68X6AT1/9tKtMcZQicKEPVVbrQrqHcSbqd+cH9RnAB6j5d2xaMpOAS6lVxGKOEWvLFg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB8223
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 03:25:31PM -0800, Michael J. Ruhl wrote:
> BMG and CRI devices have PMT functionality.
> 
> Provide tests to exercise that functionality.
> 
> --
> v2:
>   - moved data file check to first patch
>   - moved crashlog trigger compile to first patch
> 
> v3:
>   - use environment variable to control trigger tests

pushed to origin/master. Thank you

> 
> Michael J. Ruhl (2):
>   test/intel/xe_pmt: Add testing for BMG PMT features
>   test/intel/xe_pmt: Support CRI PMT
> 
>  tests/intel/xe_pmt.c | 651 +++++++++++++++++++++++++++++++++++++++++++
>  tests/meson.build    |   1 +
>  2 files changed, 652 insertions(+)
>  create mode 100644 tests/intel/xe_pmt.c
> 
> -- 
> 2.43.0
> 
