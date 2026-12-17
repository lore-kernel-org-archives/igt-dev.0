Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8161606A31D
	for <igt-dev@archiver.kernel.org>; Thu, 17 Dec 2026 07:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h1jZceOz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79E5510E35F;
	Thu, 17 Dec 2026 07:34:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0106C10E35F
 for <igt-dev@lists.freedesktop.org>; Thu, 17 Dec 2026 07:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797492828; x=1829028828;
 h=date:from:to:cc:subject:message-id:references:
 mime-version:content-transfer-encoding:in-reply-to;
 bh=a5+gYEFBQnay8f/hyUMsjychKhAiF+kdd2jWkyHBmLQ=;
 b=h1jZceOzml6xQPDk2qiR91OerxiTkOujsTJBlLn630ee78dlkGblfsfg
 LEuWcGV22hZa9PGb5/tw9ESDmtiwZMtAUKqg5BzD8ThJMY4tMqpnVEdRL
 spI9UPfs0E9I/JYy2a/xmX/BSBr/Z5vBcXSroXEhOhYe+x9Wple3lhDT+
 B2w+uk7hojCApSL6ADnchxJJBXvXoE/6rdIcJ1y26EhTnntRRRheDmSeg
 vouGsc2moZWG4dpf3nO8BfmN4UxTZH2OUO/K5IW/waec0DYKHOLD4WNX3
 WEShZX2MKFCdG+oAAUrOKR9tg9IUPagyz3MaVy7y9XHeMdpVVVzQsAumv A==;
X-CSE-ConnectionGUID: 1Fd+vDCaS3aqx/5P9x3H6A==
X-CSE-MsgGUID: zmOfy9MtQEmmHPNuCaQh0g==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6598041"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6598041"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 23:33:48 -0800
X-CSE-ConnectionGUID: XDw8ZoKLT+ioq+1QLqAdAg==
X-CSE-MsgGUID: 8cBMApOIS5OP3yDqBykIXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17371036"
Received: from amilburn-desk.amilburn-desk (HELO localhost) ([10.245.245.183])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 23:33:46 -0800
Date: Thu, 17 Dec 2026 08:33:44 +0100
From: Zbigniew =?utf-8?Q?Kempczy=C5=84ski?= <zbigniew.kempczynski@intel.com>
To: "Cavitt, Jonathan" <jonathan.cavitt@intel.com>
Cc: "igt-dev@lists.freedesktop.org" <igt-dev@lists.freedesktop.org>, 
 "Brost, Matthew" <matthew.brost@intel.com>
Subject: Re: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: Fix mem/file
 leakage in backed
Message-ID: <gpthkx3q5o7e74dvsoow5mepokdt5ksw5nj5il33mtj7kae2nj@6v2kcum5yeyb>
References: <20261216181712.1447858-2-zbigniew.kempczynski@intel.com>
 <CH0PR11MB5395D58792EC82C73AE8ECC8E55E2@CH0PR11MB5395.namprd11.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CH0PR11MB5395D58792EC82C73AE8ECC8E55E2@CH0PR11MB5395.namprd11.prod.outlook.com>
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 08:51:52PM +0100, Cavitt, Jonathan wrote:
> -----Original Message-----
> From: igt-dev <igt-dev-bounces@lists.freedesktop.org> On Behalf Of Zbigniew Kempczyński
> Sent: Wednesday, December 16, 2026 10:17 AM
> To: igt-dev@lists.freedesktop.org
> Cc: Kempczynski, Zbigniew <zbigniew.kempczynski@intel.com>; Brost, Matthew <matthew.brost@intel.com>
> Subject: [PATCH i-g-t] tests/intel/xe_exec_system_allocator: Fix mem/file leakage in backed
> > 
> > Lack of unlinking temporary files in case of FILE_BACKED leads
> > to consume system memory because such files stays in /tmp forever.
> > Single run is not a problem, but CI run where many tests are executed
> > may left temporary files and eat many megabytes.
> > 
> > Unlink these files and keep /tmp directory clean.
> > 
> > Signed-off-by: Zbigniew Kempczyński <zbigniew.kempczynski@intel.com>
> > Cc: Matthew Brost <matthew.brost@intel.com>
> > ---
> >  tests/intel/xe_exec_system_allocator.c | 2 ++
> >  1 file changed, 2 insertions(+)
> > 
> > diff --git a/tests/intel/xe_exec_system_allocator.c b/tests/intel/xe_exec_system_allocator.c
> > index 55e06aa2a9..c0c953f600 100644
> > --- a/tests/intel/xe_exec_system_allocator.c
> > +++ b/tests/intel/xe_exec_system_allocator.c
> > @@ -131,6 +131,7 @@ static void open_sync_file(void)
> >  static void close_sync_file(void)
> >  {
> >  	close(sync_fd);
> > +	unlink(sync_file);
> 
> NIT:
> From the limited reading I've done on mkstemp(), it debatably (if unintuitively) makes more
> sense to add the unlink call to the open_sync_file() function instead of here, as doing so would
> ensure the file is closed if the test process exits prematurely for any reason.  It'd also be
> arguably more consistent with the usage in test_exec().
> However, I don't think the order of operations really matters all too much here, so feel free to
> leave it unchanged.

Thanks for the review.

I would do the same, but check sync_file variable usage in whole
test so it will become clear why I unlink it in final fixture.

--
Zbigniew


> 
> With that said:
> Reviewed-by: Jonathan Cavitt <jonathan.cavitt@intel.com>
> -Jonathan Cavitt
> 
> >  }
> >  
> >  struct process_data {
> > @@ -1608,6 +1609,7 @@ test_exec(int fd, struct drm_xe_engine_class_instance *eci,
> >  
> >  				file_fd = mkstemp(name);
> >  				posix_fallocate(file_fd, 0, bo_size);
> > +				unlink(name);
> >  			} else {
> >  				mmap_flags |= MAP_ANONYMOUS;
> >  			}
> > -- 
> > 2.43.0
> > 
> > 
