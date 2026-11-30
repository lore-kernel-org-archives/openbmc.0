Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7125606A333
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 21:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K0mt1OGh
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdczj1cMVz2xQr;
	Tue, 01 Dec 2026 08:46:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::530"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796075200;
	cv=none; b=XJel5SpwskKBC7Z28/vIakX695e0JdtiMqAROuDwDZ1uABHj5yZ7XgMZexwwsjgIfeAI43Ubyt+6MAFRAuhqJ8ySi2KhaDD1fdKpdhs0WcLGgNV15jve6PZ6eIUHz2Rk/Dmmas9zd6DenJAqioMhPxylQM40O44oPDo0HoMDQ4aaR8S4rsfzHnKH2iEIhzYtP/pCq/p7sISfEu8/LJVDd3bRn5eXczDnce4vV7zm18CsucnyhbVyIvZAmwmRBQsHsr3XR8H6RFS8+qgu/ztjovc9RF7HsMGy5RRAQSTFJZcNmNuJHV9cxBJLJN3hIF8lA+RTxzCc/MjGPkTuTRr8Lw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796075200; c=relaxed/relaxed;
	bh=XhdBDzZJv8FFcvZmykBK9DO2hDphsKy7lDRJdD41CLM=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=TIg8OTCpQ/u4U8LxKRre5v+KjR7p3r9DnioTYx6hMKqy8uWgD19qUdgWOaYzayFGIwF9sA8wJpLGv+rNV/Ri8zBakzVjvcXGBf90qp1WI45TjeSx2WSYX7eIly0V41PotbmxTqjhA330kvDnhwRupQUh8BUb41ILzGUdkQj3wb0sDUasL98DXpI3vIuYOpty4CIXKB+dj1DUzkqvtxKmp1RD7/B47uLdVVTJ+OI2Ore7r3IgrXQmmhE8LYVBSwpteOGv0YVEjC90RoP+yssIGtHv9qQQSP5quC3AtbHZcudYc9iUJnpvGdkQBpFKhf8HuVQ1RoZVUK+9Kpr1QpxynA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K0mt1OGh; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=K0mt1OGh;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::530; helo=mail-pg1-x530.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pg1-x530.google.com (mail-pg1-x530.google.com [IPv6:2607:f8b0:4864:20::530])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdczg1tcSz2xM9
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 08:46:38 +1100 (AEDT)
Received: by mail-pg1-x530.google.com with SMTP id 41be03b00d2f7-cd69954c755so7888952a12.3
        for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 13:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796075195; x=1796679995; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhdBDzZJv8FFcvZmykBK9DO2hDphsKy7lDRJdD41CLM=;
        b=K0mt1OGhyZltq2YFOWH59lVNOmT02Zs9O9yUoElXV7o/qyVxcMa1EJ28pW3AT6yvNH
         l+UjmTpq+le34IOL8NY+DTs/5ed6Rgl1ZqnTOiofhletEGCL6tKHXWHP+XQaoqjXcKq0
         wp/5RP6rBOo0TLoeuwUPFlEasgdKI6XxG69ExZWT02uvZSB0uqSv3pgWZVnix1hPwdO4
         4Ht1rtuKOP/oiGMOxNjL81HWpOIXHv50cJ3uadyi/copHQk2/jY5lSBnehDMY0iB9jZ4
         5R9nIe6Y6tWIgHmwTBGGTJFAe3qe8ipItCMz6T3cxHQf4I64TmuJzapUgGq3DSmuN5Ox
         lWww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075195; x=1796679995;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XhdBDzZJv8FFcvZmykBK9DO2hDphsKy7lDRJdD41CLM=;
        b=DrmgNO/EiCev7FsjndovGDpl1gqVZYkRmN+l7kWQ5e1iOaSMBQFSq3rlKk37Wqw533
         J3xREwx1v5WuWEU5SZSI2xMcWI0n2QVUJusXe3BA8ly7nbbOt4ZyrzpwdLyA9lj1AGa4
         nlOABVLxGM7FZCUBhEKtnkrnoeb4U0p9HsWcEzt3yRZFDbg71dpwQQzUYD6LCoBfqQsg
         4tvlQMxFhn7rigrn+LHKUYaKrs9ug/S8lXb2xxopmpQ2tN07mIHHHG9ILxboWJORhx/N
         /ixSAErmxMC3BNrTAiB1aMtJUoPbkU2MJctS2P1NEPA65KkH2SzPxjHTmvCtc/Y4Y+NW
         Wqsg==
X-Forwarded-Encrypted: i=1; AL+hErFmc8WIffSZJViVExqOQvcSIhrlLpqi66qzA17z+qGgB9QpNcvnYvCla5o13YkOalrPKPBk53bG@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8I/2ayjHJtLA7PsSCavKJs02pBWsfJfjXc8rS3FesP6V+IyHYU
	hQZDImsClNMalqK94CvQTxnGnkJhokA6mGvJceJKKTrecnsImT6MEI6JNcEJlqnD5qs=
X-Gm-Gg: AZFdTZdsHwF9i0XgIYU9vpXjhwz8N+OHNfjvAsxiVmq3B4uJ0NVqjfLnT6r4+y4fJDD
	nYarx6so5UAQ0/dn+XPxlTZuKwsaMxsSP52BkQSkgLHNDR0kcVW+XxcQAjR6ZZ8uAthyLOKWazo
	q2pGMfqWdW3zQFfUUPxFHgap5+u/2alH1A7umuH0tOE2fsLJSsGLuVRQr4XYbxy/b9bYIr6Or4b
	K1HMjKnrcWB32T6211WGgWvgROav9XSRqoi7d1eTOzmMm8C9eaL82T1g2SnsxRuj634jKiCi5RH
	oVkpEgDbwvZR6/m8l2LwssS+aVSsxnYshChOKrzTxbsU6l/ra+6ennsnlBelNjN5PBBLW9/hAtY
	ozZng7DSG3Wn07rbaaO9NdYWDHffrmqXRlZtZw4yxr1LAgQ8dEUiIMugwoHiBpGL8kpxJ1x9Hyq
	ajLlMcHFtQ2gs6Rvw+gcYRHTzEtx6VTrcj5H97S5CmThGe92kT3q4aCArL+0k3rOVbiwTvbdBMR
	qiz2v+MjTBlhLCEX+gJxzVGvCZkl+zSOTezV8AGSm2A76+zCNHGFGLNJKKyVjCstpgmKoZV7zSt
	BLLEUBkbFv2TcnZ20bN8+uwXdnDyIFz0pP9It2qxIUY+AGqqGi8EX4vlDn3LGNpRPvYp0TvJQUv
	+nBwVHp4QpPr5Gg==
X-Received: by 2002:a17:90b:2b46:b0:3ac:7f4c:a68c with SMTP id 98e67ed59e1d1-3b41cb0d0e2mr38097356a91.49.1796075195289;
        Mon, 30 Nov 2026 13:46:35 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm56994403a91.15.2026.11.30.13.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 13:46:34 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	linux-clk@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
Date: Mon, 30 Nov 2026 21:46:33 +0000
Message-ID: <20261130214633.4152707-1-william@wkennington.com>
In-Reply-To: <179603344431.3767986.8615044740354238245.b4-reply@b4>
References: <20261130090802.714600-1-william@wkennington.com> <179603344431.3767986.8615044740354238245.b4-reply@b4>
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
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
> You are explaining what you are doing, not really why you are doing it.
> You've got a boot firmware that gives an initial state. This is fairly
> usual and we don't lock all the clock controllers down based ont that.
>
> Why should the kernel be unable to to touch these clocks now ?

My bad, we have been carrying this a while and when I first glanced at it
I thought it would be a good idea to just send as-is. You are right, I
don't see a good reason to keep it.

Unless Tomer knows of a hardware constraint I missed, let's drop this
patch. Thanks for the review.

William

