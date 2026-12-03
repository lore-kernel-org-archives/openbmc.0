Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD833606A32C
	for <openbmc@archiver.kernel.org>; Thu,  3 Dec 2026 15:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iBR2G92c
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jgJmS16fXz2xSS;
	Fri, 04 Dec 2026 02:42:48 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::330"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796312567;
	cv=none; b=j5F0OxVOwdq0oxnM/TEIg+JrgKCzt4iHxKW+LL7B3vzWPT8QjObreAoHwJeegdQ+ZDVc87KLLpRB/8CCK9l9B7/7uEa1t5dvcLpXiHaPvSvLnqazrCJ9th7uWGsKcGZD09Rw4W9m15nF/cMOjQHdT1/Uy0MV7U+gY/Gj63Rblm/R0XKpC5lUgMCOBuxv6gAPeh9+Yq7W4IQY2zR4JWNm+V1549lYi1U5eks1i0nNDxE2GlQRocRr6kbb4Sy4zZXnWadTc5U0hlOrto8Csn9JQu6TBw/dyrbM7hkiscenGNp0ZIz5za8MnNCPDo4cePq0cc4zTWXspS3qN9jrDc/jNA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796312567; c=relaxed/relaxed;
	bh=qlSYtnMFXbVz3ORnP9+L5lBwMobQDUSpwK+6V9K7pc4=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=VFDKVLwbp6OEcjl5cwdnxF6027FzCXkmNrxFUao0IVmS4FdjAAXbUcC9fEpTo0ePO6pfspaauItidU3ij2ewA58eDoEtT+QTEy0aFRure7opu3vrS1BdtQ8EyCMbRsYhK5+lqUiC/87Dr6rmojGhK4HdBoqrq4xvbDadpf8f5t/0G5GZLEheuPYBzQs9LJ/rbWftNI2ksrlLMB5rFFdCSdz34fhDywp96vzwfeoCn9GlNBect7cnoe60GUz0AjEIrJFSfgYdEuurV0bxuix+zfwD2IymoA3g3Pb2idpvjXxOAF4eFJx4LVLf8JQMKbCbNynAWLa/cz7V/jV9VWTN7Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iBR2G92c; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com; envelope-from=jbrunet@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iBR2G92c;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com; envelope-from=jbrunet@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com [IPv6:2a00:1450:4864:20::330])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jgJmN1hFZz2xLs
	for <openbmc@lists.ozlabs.org>; Fri, 04 Dec 2026 02:42:42 +1100 (AEDT)
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so132907795e9.1
        for <openbmc@lists.ozlabs.org>; Thu, 03 Dec 2026 07:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796312558; x=1796917358; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qlSYtnMFXbVz3ORnP9+L5lBwMobQDUSpwK+6V9K7pc4=;
        b=iBR2G92cgCrUuwWQlvrFGALZr2VuQB8p0FtoNx9NglKqEFIKCGQVtMcy4hCEZZWcRs
         1uBG6ywPo4KeNJ0Te2OwFzA/Eyc0KX0HMgcFL9Hr5MYrMmiqN/2CXM3TCCESvnMkYTXr
         n3rxULAThyfURjmAra5yqCOv2YMVaF505UoCC2/BZ1A/InB75e80Zauor3vUQsG8YL0x
         jEokROOsw0G5Bwhf8CZg+cLJZJkf5Lpqf7kh9mo6fJqWB98WOnkxf60yqe4N7MjDCz8T
         2xLv6V9SbqEBiLNVlCOAlivn0H2YEBgo/hVAImmrXcafjj2INFcyXa45weMa5sZkSoXo
         Z5KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312558; x=1796917358;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qlSYtnMFXbVz3ORnP9+L5lBwMobQDUSpwK+6V9K7pc4=;
        b=na9e0g/ft2fc1dCdIFxq6eOhEHrr3qRJi8rj4Lhix9QhNRoJTvRQ15p254hGuIVZU+
         3a66b4mmubEz+/6jvTnkZQINPFKkg5U6kJGaIZ4eYQG9TafKSHUHOQON+MfOdPtrCeSC
         0f9yI/qS1gbsBy6wGSEVBURSBSkrRWOELfi1ainhXkpDbyw+gYcFUhTl9vhXxT7DXyaF
         JDbwO248715ZhQ8y1v0s9OvDS9l1H8vPS71zM7GVnnXPd0ZVhuoHESvFwL93I40e8Pl8
         4VxOnxaif2yXpi4YLd4FtxR/jZvCPFVF23o41qmrwFtwk85twW9BlNlmwOJ2tbY/+MJu
         Esfw==
X-Forwarded-Encrypted: i=1; AL+hErEX3HOGcC8MAr2djQvxoYEU2/J8PDjtVn5YTvixnezlH1HqV9+iWQYGQ+mvQ44g2LYuIY0a8qis@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/HSPG9HgZAQ4C1hRG91jndU5GscOjLV1ktq1FX8rQlyXrCghDk
	g2wUiuRsDL8LxbHcgneBM17J0cHTFca7Zu9ih8uNAdAzhHeVIguhivf50HLYpaw9SoU=
X-Gm-Gg: AZFdTZcP5V7t3XrhZzs9q2vY3qO3THG8xUsCG3EDB6HLnNt04bi60G6afH3ERRwLXw8
	r/XTVrL5axGcb8F+5jeEhSVezAt9xjxPrh8igJUGNy/QyqgJsMxNQaT8RK42tJ8skA8L3WEdYxC
	a+U/C7eM++DFHYEojeR+HTNx4wCrwC4GwGLtYLtJaU7EZj9QyROMZdABT0uRzzznn6L1TEWrHo/
	u24hhAB2bNV6ddJIZ8V+aCpLRX3JvOXgFh/kKbGFBvdKbEDfbXRy052fTgoa0WgkRa/4iDqNaKa
	45ByNPCQuTlifv5XAkcSLXzVelYewHjCRA8GH5Ui0Tom/L3ptz1jV+YLlUeqU3pI2C6xKOoonC0
	nfSf1Cy3hHzkI0wEFO0taEt1naIUb2MYKAgF4bJ5TeFvYb/OIIoZCgIucUttWEcL+uRSx93Ffeo
	X6jg1or1Sm81EE9+99ZzOPD/CqF+e+wQH0hdQijboOp8WYw5rbeO1txzxeGYECbO7JBMAkZ1y5T
	wioQiKlmE91A+RrVDZT/HYtDkJhP072a1hIfbRSnTquG3tM+SHY4zZGNU0LIJdLBA+tBiPPJSTV
	8w27OSOI2qfDrwOG77ynk23MLo53AiySkGP63BscT05zosCA1g==
X-Received: by 2002:a05:600c:5307:b0:4a7:9025:5c3b with SMTP id 5b1f17b1804b1-4bb88921468mr836466035e9.19.1796312558324;
        Thu, 03 Dec 2026 07:42:38 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c4353d6sm81403225f8f.56.2026.12.03.07.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:42:37 -0800 (PST)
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: npcm7xx: Mark the dividers read-only
From: Jerome Brunet <jbrunet@baylibre.com>
To: Tomer Maimon <tmaimon77@gmail.com>
Cc: "William A. Kennington III" <william@wkennington.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>, 
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
 Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org
In-Reply-To: <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
References: <20261130090802.714600-1-william@wkennington.com>
 <179603344431.3767986.8615044740354238245.b4-reply@b4>
 <20261130214633.4152707-1-william@wkennington.com>
 <CAP6Zq1iMg4H6+dWg2OXZ-8XXxOT9V_2tpsu089yPpouVeFqWwA@mail.gmail.com>
Date: Thu, 03 Dec 2026 16:42:36 +0100
Message-Id: <179631255656.3767986.10531041529023754732.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1149; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=vTLjW+JymY8c74ZJcKSVDIAtCxJUA5RHnYnucIXVp0g=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCvW/e3lh7v7Jba+0W5VWVk4SfzPhp1fUxpOTlK0Zhy
 7pXWvZGHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZjIin2MDI/EuMJ3p/gvkPJr
 FanddKvAY433pgN7/C7/9ec2NNkaIc7IcK7vfn1I0tLVdl2Htsfd1RG1nim2PTrxr9ijRS8aT2n
 OZAQA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-03 11:54:37+02:00, Tomer Maimon wrote:
> Hi Jerome and William.
> 
> 
> On Mon, 30 Nov 2026 at 23:46, William A. Kennington III
> <william@wkennington.com> wrote:
> 
> > On Mon, Nov 30, 2026 at 11:10:44AM +0100, Jerome Brunet wrote:
> >
> > My bad, we have been carrying this a while and when I first glanced at it
> > I thought it would be a good idea to just send as-is. You are right, I
> > don't see a good reason to keep it.
> >
> > Unless Tomer knows of a hardware constraint I missed, let's drop this
> > patch. Thanks for the review.
> >
> > William
> 
> This is a platform design decision, not a hardware limitation.
> On NPCM7xx, BootBlock is intended to own clock configuration,
> including the SPI clocks that feed the FIU.
> BootBlock selects rates that meet the board and flash requirements,
> and Linux reads and uses those rates without reprogramming the
> dividers.

Are you sure it applies to *ALL* the clocks in this series ?

I mean AHB I understand but SD, EMMC, SPI or even GFX are all stuff
that tend to change rate at runtime. That is not ever needed on your platform ?

-- 
Jerome


