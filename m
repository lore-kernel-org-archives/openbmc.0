Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF41606A31A
	for <openbmc@archiver.kernel.org>; Thu, 24 Dec 2026 04:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bTU5SJGk
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvwTK2KPPz2yVZ;
	Thu, 24 Dec 2026 15:13:25 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798085605;
	cv=none; b=MMXgWdcy41W6opge4QuSfjWAoem6q7dVH9IHprytTO/qWCwGEPi7UX+YprNA9Xu3oQe4RvrPpPoy/2Ml4Y7xiN++MKO71FRm3CE9d/+4Lm8JozPQ3rJ/UJs54Vv3xQg0sUPpO3qUY/KXND5poqV2NhxFfiSypt1lxEcytlVQS3ZMGRUfOdPQTkvbUcRLPey87tmfTEYa05ZWXuwXv3OxwchAaCNoaDpHyZPSSs7aQtYjP+HJ5mfqEEwlNsy//NNuQO/4OMoUHJo/ThJIEzWbdrf3MRe+uKn3Feu9gD55kFjdWMJdao426eW7+2g3ib8+SPT9rOeHhIyMGCgGia6WJA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798085605; c=relaxed/relaxed;
	bh=zAGA6mzQGqlmkLU5dEQhVMEPOzE3FVV/ww1Nx9GLDjU=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=ANOX56ZSOwdNGkOz4eXCgRqovfR9DyJW43ko/vEczbnN9hoexyCkoA0U/2tol2/uqqVnyvijQpUl3DsDpM6Q+uQV40E6p32AAO4bgr6IbcRSCg3UkOnTF+f1JJBvKd3Hno3zyT26dLUqWYcSITGHw9LdpNwJDuKb8YAGhZNl8O/vCVCSiPvWkQlR75llNebTFKf7l3IkeeqoSZxueZnbnz3s2jl9yCdp6vFOngm2kwD1MJky5wc/7eqrL8wGNsyY5nKPUrSPZ1heClqiXe9O6WZr/lHqV+gvGqS44wXuoXmcPiKZrZ298kWw+CytvSVtp+/yBbft/cP/kTc8EAV0TQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bTU5SJGk; dkim-atps=neutral; spf=pass (client-ip=192.198.163.14; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bTU5SJGk;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=intel.com (client-ip=192.198.163.14; helo=mgamail.intel.com; envelope-from=lkp@intel.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 66 seconds by postgrey-1.37 at boromir; Thu, 24 Dec 2026 15:13:22 AEDT
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvwTG5mDPz2ySc
	for <openbmc@lists.ozlabs.org>; Thu, 24 Dec 2026 15:13:22 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798085603; x=1829621603;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=zAGA6mzQGqlmkLU5dEQhVMEPOzE3FVV/ww1Nx9GLDjU=;
  b=bTU5SJGkSIyvL/VT0pERbTMgTE7RazKDfKf9BMaBGVADLj1dm1hqqMM7
   4WNHVps/faPo/qUsHIzF9kqApjSWPLaqdD+L3sYRQPFmqP5A+ttJ28rtD
   /cwEh2ubVx9dQsQVZ9gnCnsFHaKecyrsUJMEGa1Bv7wiMukQuGyLfo6v9
   FJCHODXABPXsgsVhsCw8XiLbo4iwAQxFUwJDb8fSOUg/qUwXkMHMrq5nB
   jePH5DKBu8XybrFBMPYakEmaBVrIHs5nTNSuc9guYmwd8q942ibYRb0e9
   VJXjD/vSKpAMT9Fq+N52MN65kXfQ13aXlFTfQwpX1Ru1MFE2Br7XxOOIP
   g==;
X-CSE-ConnectionGUID: MN7tOHi7SzKPUhRB9D9R/Q==
X-CSE-MsgGUID: muBb2yqJTM2jRZk8hAIluA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7172396"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7172396"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:11:56 -0800
X-CSE-ConnectionGUID: +OCFkRZYTU2Mji2ebkfR5g==
X-CSE-MsgGUID: Tnv5Cf92RLaF6bavuQFJQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19595901"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 23 Dec 2026 20:11:53 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgaBC-000000001gB-0sfx;
	Thu, 24 Dec 2026 04:11:50 +0000
Date: Thu, 24 Dec 2026 05:11:15 +0100
From: kernel test robot <lkp@intel.com>
To: "William A. Kennington III" <william@wkennington.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Jonathan =?iso-8859-1?Q?Neusch=E4fer?= <j.neuschaefer@gmx.net>
Cc: oe-kbuild-all@lists.linux.dev,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	Stanley Chu <yschu@nuvoton.com>, Jim Liu <JJLIU0@nuvoton.com>,
	devicetree@vger.kernel.org, openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add
 nuvoton,disable-gfx
Message-ID: <20261224050052.EFsg17Qr-lkp@intel.com>
References: <20261222101842.848164-1-william@wkennington.com>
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
In-Reply-To: <20261222101842.848164-1-william@wkennington.com>
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

kernel test robot noticed the following build errors:

[auto build test ERROR on robh/for-next]
[also build test ERROR on krzk-dt/for-next linus/master v7.4 next-20261221]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/William-A-Kennington-III/dt-bindings-soc-nuvoton-npcm-gcr-Add-nuvoton-disable-gfx/20261222-101842
base:   https://git.kernel.org/pub/scm/linux/kernel/git/robh/linux.git for-next
patch link:    https://lore.kernel.org/r/20261222101842.848164-1-william%40wkennington.com
patch subject: [PATCH] dt-bindings: soc: nuvoton: npcm-gcr: Add nuvoton,disable-gfx
config: powerpc-allnoconfig (https://download.01.org/0day-ci/archive/20261224/20261224050052.EFsg17Qr-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 16.2.0
dtschema: 2026.13.dev3+g7f5e7dc51
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224050052.EFsg17Qr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261224050052.EFsg17Qr-lkp@intel.com/

All errors (new ones prefixed by >>):

   Documentation/devicetree/bindings/soc/nuvoton/nuvoton,npcm-gcr.example.dts:46.41-50.11: ERROR (duplicate_label): /example-1/system-controller@f0800000: Duplicate label 'gcr' on /example-1/system-controller@f0800000 and /example-0/syscon@800000
>> ERROR: Input tree has errors, aborting (use -f to force output)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

