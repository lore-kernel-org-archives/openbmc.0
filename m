Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AA32606A31A
	for <openbmc@archiver.kernel.org>; Wed, 23 Dec 2026 21:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gPSykOdy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jvlp116b9z2yf5;
	Thu, 24 Dec 2026 08:42:17 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.134.164.83
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1798043334;
	cv=none; b=FzLhJ4s2tSkFXGYp2r7PZMG7f+xvmv9B93fNoyUSf5+mWtfLY6ey8kp4N6yAMoMVkLEGcrdpEmlYEZZ+/Sdsfop7sO6YiFs7ELrS4HnJEb+yOzDsKfn/puAXAGn0gTg/8wUGoXGZNGZfAUuElJKHJfAfBO+wsvC0xvaf89UDhWsYbeDIej1Qv/XbVHVV11x5EFT/yVQ1zhfFVRVcUV91s/fq4EwjWCWqqJXmQIpA7DMSKPpi5mIjQtDPSUrnZIEzSI9fXKvFcL0BzZwYL5G2UQuDtz7hRy6ALDR1p6srLw7CuZNFLiVD3GFhkygK7W0aTP1sp44uCuEZcD6ER6x/xw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1798043334; c=relaxed/relaxed;
	bh=8PQVHw9tBFLHIjinFv4zhW0Nd8pFjwfOqGY0sr73p5E=;
	h=Date:From:To:cc:Subject:Message-ID:MIME-Version:Content-Type; b=JQzeq62RDzifM8lNvhRnWGf/njKoCUZRJiQKrzRHI4qBwyer1OJEK7gxL0vxZ6V1tS7LxIR7MT3HzWyZ9uXXQRhnOjOkw0wQG73A/U6h6vn3xu4MiIwgr0kuzKDIQfEXJR6k654uJut6cEM38rnZlB4nJhQwiXjOHC8mhsM4yCtoEgMrCGgDaebtFZj4EOuu3ir2eoNPnNijgdPHDDYGstG3oPdI4Ui1ROkqqUoHMpU07tC72F4vwSxs2qCunG2B8Tv5eQ/ZGd/8wqMZF+wobtdClwZ8ktr6iqPaIpDFgDE6SbQYCa5svgP+BgahqjCnF0fZfxV9kz5t/r+cPvDKVQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=inria.fr; dkim=pass (1024-bit key; unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gPSykOdy; dkim-atps=neutral; spf=pass (client-ip=192.134.164.83; helo=mail2-relais-roc.national.inria.fr; envelope-from=julia.lawall@inria.fr; receiver=lists.ozlabs.org) smtp.mailfrom=inria.fr
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=inria.fr
Authentication-Results: lists.ozlabs.org;
	dkim=pass (1024-bit key; unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gPSykOdy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=inria.fr (client-ip=192.134.164.83; helo=mail2-relais-roc.national.inria.fr; envelope-from=julia.lawall@inria.fr; receiver=lists.ozlabs.org)
X-Greylist: delayed 64 seconds by postgrey-1.37 at boromir; Thu, 24 Dec 2026 03:28:51 AEDT
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jvcrM2f0Qz30FP
	for <openbmc@lists.ozlabs.org>; Thu, 24 Dec 2026 03:28:51 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=8PQVHw9tBFLHIjinFv4zhW0Nd8pFjwfOqGY0sr73p5E=;
  b=gPSykOdyChu8CKc5izT06fTfi1tLsFcDVOrfEX9Hbm9x9jmTz/YWJpOI
   3ZXSacI9jToJfWGNLPKZQunkjo6fzN5GsYUnDh1WaE1l999BoodVrokK4
   G6fz6QT7qR5Qs8uefuMwUqbVSnqhp6kldxrWP1qIGF0ig8jurdeY17fvj
   w=;
X-CSE-ConnectionGUID: Lwh/5pN/QWe1wlRY/4+46g==
X-CSE-MsgGUID: EaKY20uxSaGnicBmmU4uSA==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=SoftFail smtp.mailfrom=julia.lawall@inria.fr; dmarc=fail (p=none dis=none) d=inria.fr
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="311775848"
Received: from dt-lawall.paris.inria.fr ([128.93.67.65])
  by mail2-relais-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 17:27:41 +0100
Date: Wed, 23 Dec 2026 17:27:41 +0100 (CET)
From: Julia Lawall <julia.lawall@inria.fr>
To: "William A. Kennington III" <william@wkennington.com>, 
    Andrew Jeffery <andrew@codeconstruct.com.au>, 
    Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>, 
    Tali Perry <tali.perry1@gmail.com>, Russell King <linux@armlinux.org.uk>
cc: Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
    Benjamin Fair <benjaminfair@google.com>, openbmc@lists.ozlabs.org, 
    linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec
 support (fwd)
Message-ID: <aad6607a-85b3-6916-490b-f2a3242ee6b7@inria.fr>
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
Content-Type: text/plain; charset=US-ASCII
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



---------- Forwarded message ----------
Date: Wed, 23 Dec 2026 17:17:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec
    support

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261222015316.1546428-1-william@wkennington.com>
References: <20261222015316.1546428-1-william@wkennington.com>
TO: "William A. Kennington III" <william@wkennington.com>
TO: Andrew Jeffery <andrew@codeconstruct.com.au>
TO: Avi Fishman <avifishman70@gmail.com>
TO: Tomer Maimon <tmaimon77@gmail.com>
TO: Tali Perry <tali.perry1@gmail.com>
TO: Russell King <linux@armlinux.org.uk>
CC: Patrick Venture <venture@google.com>
CC: Nancy Yuen <yuenn@google.com>
CC: Benjamin Fair <benjaminfair@google.com>
CC: openbmc@lists.ozlabs.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-kernel@vger.kernel.org

Hi William,

kernel test robot noticed the following build warnings:

[auto build test WARNING on soc/for-next]
[also build test WARNING on linus/master v7.4 next-20261221]
[cannot apply to arm/for-next arm/fixes]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/William-A-Kennington-III/ARM-npcm-Add-CPU-hotplug-callbacks-for-kexec-support/20261222-015316
base:   https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git for-next
patch link:    https://lore.kernel.org/r/20261222015316.1546428-1-william%40wkennington.com
patch subject: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec support
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm-randconfig-r2108-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223171135.Y8kbZoE2-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 12.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261223171135.Y8kbZoE2-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm/mach-npcm/platsmp.c:108:14-35: WARNING: opportunity for ARRAY_END

vim +108 arch/arm/mach-npcm/platsmp.c

94160556b49645d William A. Kennington III 2026-12-22  105
94160556b49645d William A. Kennington III 2026-12-22  106  static void npcm7xx_cpu_die(unsigned int cpu)
94160556b49645d William A. Kennington III 2026-12-22  107  {
94160556b49645d William A. Kennington III 2026-12-22 @108  	u64 *stack = npcm7xx_cpu_die_stack +
94160556b49645d William A. Kennington III 2026-12-22  109  		     ARRAY_SIZE(npcm7xx_cpu_die_stack);
94160556b49645d William A. Kennington III 2026-12-22  110
94160556b49645d William A. Kennington III 2026-12-22  111  	local_fiq_disable();
94160556b49645d William A. Kennington III 2026-12-22  112
94160556b49645d William A. Kennington III 2026-12-22  113  	asm volatile("mov\tsp, %0\n\t"
94160556b49645d William A. Kennington III 2026-12-22  114  		     "mov\tfp, #0\n\t"
94160556b49645d William A. Kennington III 2026-12-22  115  		     "bx\t%1"
94160556b49645d William A. Kennington III 2026-12-22  116  		     :
94160556b49645d William A. Kennington III 2026-12-22  117  		     : "r" (stack), "r" (npcm7xx_cpu_reset)
94160556b49645d William A. Kennington III 2026-12-22  118  		     : "memory");
94160556b49645d William A. Kennington III 2026-12-22  119
94160556b49645d William A. Kennington III 2026-12-22  120  	unreachable();
94160556b49645d William A. Kennington III 2026-12-22  121  }
94160556b49645d William A. Kennington III 2026-12-22  122

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

