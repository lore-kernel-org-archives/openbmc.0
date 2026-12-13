Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2A2606A31D
	for <openbmc@archiver.kernel.org>; Sun, 13 Dec 2026 13:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cswaptdD
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnPhn50zDz30Vn;
	Mon, 14 Dec 2026 00:45:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797169545;
	cv=none; b=G5SCjbHbdqzay7SfVCNOSIP7GaMh1Lgz+9NCGzUUlnyq75rMDC80NSvWlfvGt8g+ZGywVp+E9rnNVwdFdkpF3bstYIb/lS9kBYmIu9dvcinAJJIMFnhYRaFcgiyzK+8gGx6AmTJtdyQMNCzfcng26L/2cAsADwY6ISCjLHEtWp5GcHPto/s/oOunxfZVkUYwCrW0jzEow9jImgWcyY/PZWSmLR44dvCgnvlRso4JZpJjROYsEnJU3Y5Odjj4H2N2ZVv0GlZVKCY0A70kfhxebTsbIL1DTg94mHSw6dwU6H++fAH8UMUxQSBhpgPwFx8EFhOFP214LtG33fGRtRohMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797169545; c=relaxed/relaxed;
	bh=LG1k4RD1mEraBCU6LFYwz0sxF7rktKZjETajz/e6cIg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=h9BJ/7wmJ+XS0d1ZmvAod7kLhIpTa+CqXzKVmrTuRbFUdCYnGAhEwOhRpOpb+DTA5YD/Pq2do6iqHWUp2ZinEFcybKhOKMAizrVsO5ssiKqVp1OxuZez7nAqdmQCpKJdXZ4SEqYffoY4v39EuLU/u3krx6OeADK+xG5ga780jiCIdqXrWRBbihJPRbhJn1R2WR2Z8TRpQGjSgePPmHR3SJT0613YByPlZa03nCTuiBCpBnFhva7n02s4yC4d5my8t50daGRzD+B8Jq7X4OMtnavyMMuGQ1jkMlGqz7BH5anO5ts3BO3huJw4KgEI8mG/j7X6qDhN6ueKK1s7BIlqSA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cswaptdD; dkim-atps=neutral; spf=pass (client-ip=198.175.65.18; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cswaptdD;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=198.175.65.18; helo=mgamail.intel.com; envelope-from=andriy.shevchenko@intel.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 64 seconds by postgrey-1.37 at boromir; Mon, 14 Dec 2026 00:45:43 AEDT
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnPhl3m3bz30CZ
	for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 00:45:43 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797169544; x=1828705544;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=LG1k4RD1mEraBCU6LFYwz0sxF7rktKZjETajz/e6cIg=;
  b=cswaptdDfOhkcu0gw4YJlkExcuoyBgFn3PA9LmRNEKGMc9vdWxhc8roH
   c3OjS1lU1/UkH3WZUKkINf8kFyFK0aS7dTbcCbs7xbsbtmzWd0SDGa+SD
   fVllMFspZ7OA4dpSewlHLZZAng2oud6zAm/VVnp0OAb/ZMJgkC8u9Icyn
   8XdhuU//UlyRSAuzDrmtmHU3Zb1ij8XSnLF1q1rz4zNGfZrClx2lRDF7/
   IhkblK9FFdQACO+W84vPDZ8cuqOEapSD3No4omQylflUZWMyDVf1HOorg
   SuAlLk1COvcrlo0h7fsjkkIVJOKku58cDLnQbfrd2RooOeFMbrtnGQuQD
   g==;
X-CSE-ConnectionGUID: JGGLLGP0TWaaGWfJxH+PkA==
X-CSE-MsgGUID: FJ3QRUzTTaCsR0l3gVSyJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6223522"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6223522"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:44:34 -0800
X-CSE-ConnectionGUID: Yf3nINDjTDSyoeWPft24qw==
X-CSE-MsgGUID: g9HnvLiLQKG1ktvkn3HlAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16831501"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 05:44:30 -0800
Date: Sun, 13 Dec 2026 15:44:28 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: adc: npcm: initialize wait queue before
 requesting the IRQ
Message-ID: <ax6hPAIdFN6Pepaq@ashevche-desk.local>
References: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>
X-Mailing-List: openbmc@lists.ozlabs.org
List-Id: <openbmc.lists.ozlabs.org>
List-Help: <mailto:openbmc+help@lists.ozlabs.org>
List-Owner: <mailto:openbmc+owner@lists.ozlabs.org>
List-Post: <mailto:openbmc@lists.ozlabs.org>
List-Subscribe: <mailto:openbmc+subscribe@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-digest@lists.ozlabs.org>,
  <mailto:openbmc+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213-b186-v2-v2-1-d8cb7f1621fd@stu.pku.edu.cn>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 04:21:32PM +0800, Yuanfu Xie wrote:
> The wait queue is initialized after the IRQ is requested, so the handler
> can wait on it before it exists.  Move init_waitqueue_head() next to
> mutex_init() at the top of probe.

Slow down. Read the comments already given.

-- 
With Best Regards,
Andy Shevchenko



