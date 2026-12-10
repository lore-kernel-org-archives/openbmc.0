Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09652606A680
	for <openbmc@archiver.kernel.org>; Thu, 10 Dec 2026 20:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ig7Xfx4+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlkD475Pkz2xlh;
	Fri, 11 Dec 2026 07:03:32 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796933012;
	cv=none; b=HtMGAzBMMtxWKjPVjGWPdoLoJLU1EnY7uevXLqVhtemDXk1Zurc9Q1GBCxiguGW2NCRzLhLai7lpU1KkMR+tKxFFDshcp2k+IqbgaMpaOovXudtgWaHCQEiWPpYhoXoFI6gucVKZ0hdpKkogngDeoNmoYDt8r0RG3slY/Zfyj4YwNz5/il3PnI2Oh/1p8EF/RtRAmQ8FqT7Lbu4xbw33B8G2Qn0D7V0T0QU55QEMQslISO5otjtCeLPsmxN6SRaZJqAvLo6SNpupcKkMDJCgcBBlWCuQbEtRGCw55NOOg4w4vPrNjLSUJgkwbjUnoX302N6VsaBtBRoiZGQW4NE8Rg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796933012; c=relaxed/relaxed;
	bh=8sn3fOZFYX2z48ygplRcOzja42C4WTzbgE7GhXO7OEI=;
	h=Message-ID:Date:MIME-Version:To:From:Subject:Content-Type; b=KgmApTXKm444NORGGc2i4I2BG9ApU9dAqKdvSk6sCfRZV7N0qrAFGDliq9KNLUBXZXGdQKcWY1OECICfcK1E0kqmmQuhL6G2/79w8HDxXBXsmWzQUlA7CJYuhgFhRe9+ptJNdxW2QKXKvuwRbQR459y2bHWwHRgyFj2docwZcbVuDnilH4cH7g6M+53ef/yPStyISJO4Qy7S8xfWsiurJc/IEFmEFWbTvtACXKPFW1ZdGVRHaQPjdBFT3L5u6roIxn+t0Qi++NZYFAs0mdOoJs1chchVFABCto3i4vl+zIBIu71r2+/Nk3iLbYXFmPJN5xh9EXOEFTEhpDxTP1hXqg==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com; dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ig7Xfx4+; dkim-atps=neutral; spf=pass (client-ip=192.198.163.14; helo=mgamail.intel.com; envelope-from=jason.m.bills@linux.intel.com; receiver=lists.ozlabs.org) smtp.mailfrom=linux.intel.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ig7Xfx4+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=linux.intel.com (client-ip=192.198.163.14; helo=mgamail.intel.com; envelope-from=jason.m.bills@linux.intel.com; receiver=lists.ozlabs.org)
X-Greylist: delayed 64 seconds by postgrey-1.37 at boromir; Fri, 11 Dec 2026 07:03:30 AEDT
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlkD22kYmz2xgv
	for <openbmc@lists.ozlabs.org>; Fri, 11 Dec 2026 07:03:29 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796933010; x=1828469010;
  h=message-id:date:mime-version:to:from:subject:
   content-transfer-encoding;
  bh=8sn3fOZFYX2z48ygplRcOzja42C4WTzbgE7GhXO7OEI=;
  b=ig7Xfx4+Xh65A3ibPZD0sm/uXT8FHFSn7g9J6jhkAF2VZRgXr53ZQyW3
   QTlfzMsQK/rKXLs6L8OCM2n39xCAZsFlv49BsBW9lsCSnuQGxOvSpHSpF
   0v/Ti3kViHyFvCn63B47RaBl8kkj7+PFKyA7o2VXAVBI4II2kn9KZYogm
   aUu5yi3dn96Pt4pcNLAMENOQtEpACHDL+M6ezzd3C0VdW08MuPXdaH9bf
   IOnxGzNZZ61tMsH6phe81xKKtJL+2Vo2L/P/ffNtwLJyYFerkETBrNwkl
   WRcsU4zwFZSoHo7O3WjU+xyOCJFWiC5MhJGaebwiLIZ0tB/VeUd2pfkkA
   A==;
X-CSE-ConnectionGUID: 0zu9tA0XRwea/JHzQ4UHXw==
X-CSE-MsgGUID: cQFSK/WsRH+IVQyL8hQ9wA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5933241"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5933241"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:02:22 -0800
X-CSE-ConnectionGUID: C2eqvuWETqOI7CY1Lz/vCg==
X-CSE-MsgGUID: IYK3NtNuR8CoADKHwCBU/w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17319996"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 12:02:21 -0800
Received: from [10.125.161.118] (unknown [10.125.161.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by linux.intel.com (Postfix) with ESMTPS id 116A220B8CD1
	for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 12:02:21 -0800 (PST)
Message-ID: <51b5d2e0-14d1-410f-ba7d-5f2dd7b6dc95@linux.intel.com>
Date: Thu, 10 Dec 2026 13:02:20 -0700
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
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: openbmc@lists.ozlabs.org
From: "Bills, Jason M" <jason.m.bills@linux.intel.com>
Subject: libpeci rework for AF_MCTP sockets
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The current PECI library, https://github.com/openbmc/libpeci, relies on 
an Intel-specific peci-legacy kernel driver. This legacy driver is not 
available in the upstream kernel due to the ioctl interface that was 
rejected during review.

In its latest processors, Intel has enabled an MCTP-based PECI 
interface, which can be accessed using a standard AF_MCTP kernel socket.

I would like to replace the current libpeci ioctl-based APIs with a new 
set of APIs that use an AF_MCTP socket along with some additional 
enhancements.

If needed, I can try to stage the changes with a build flag to reduce 
the impact.

Is there anyone using the current PECI library that would be impacted if 
I made breaking changes to the API and completely removed support for 
the ioctl interface?

Thanks,
-Jason

