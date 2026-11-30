Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C93B606A320
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 10:11:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n5mgBzLZ
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdKXw55fSz2yHD;
	Mon, 30 Nov 2026 21:10:56 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2a00:1450:4864:20::52a"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796033456;
	cv=none; b=htXfiEGGb00cCRV1z8bIZOXWpe2o4IB8d1tkiZDc+EBY/tBwgXD7wGHzmL6DcU8YSzLrjkArkPBqpvaYF+gwolpJ0Yp4iu1oca7kX9GB26TO6Ru2z2EVG7mo31kr1FDLUO09uvYJ9Yzk7LfNDUtC/zJFUzaj23FHYinjWxmAeEERznDRNGcPpRlJLvrpAgYuPFDhm7JPvklKKJ/kOvAUeIgIlUbFDrhzfalmYumHluGvszGO0xbF8VTp0sZ3yffqQItIjztiHew8NPpnBjcRRxnEo4ltY19TxATQFRxcCL2vIZpBBiiUytj9e8FfJudfbjpzp89kBV1Vhe2SoDTBAA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796033456; c=relaxed/relaxed;
	bh=chvSXZ/s/WKEALYR4wlEWKblxFwYdOOsFD2VQkCeq0A=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=RTxH6t8J9geI7/Hufu3haU3CKEWyhvTfNM/7yqMK5fWTY7DLxqBz/u4Xfg2r5TRrJkRxFIEbSjSBEVwRKs5eWqwu/Ld/9wNRMYUIxXS/+l3OaGpUgtXko1SeWUnGS1oBSLMcJOgxMLOO7scmr0YHv0InXlq9fbhP/hn1D6Rab1+hjGBGsDhMiuFsTU7PGGYyEfhV7wQuVctcOtclyovC7g6I0gyHT/soTLHzLGWOJq06RsQhOrfshbnAMQ+k5WFXQdrxCxC87bCHp1Re8MX8tWVytY8RssviQb2H0ceyaPSZfSzEVQNpGjO8uSBZXmJPkOuxggPq5sdiIqv2/Twxxw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com; dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n5mgBzLZ; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com; envelope-from=jbrunet@baylibre.com; receiver=lists.ozlabs.org) smtp.mailfrom=baylibre.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=n5mgBzLZ;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=baylibre.com (client-ip=2a00:1450:4864:20::52a; helo=mail-ed1-x52a.google.com; envelope-from=jbrunet@baylibre.com; receiver=lists.ozlabs.org)
Received: from mail-ed1-x52a.google.com (mail-ed1-x52a.google.com [IPv6:2a00:1450:4864:20::52a])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdKXr64Z1z2xNC
	for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 21:10:50 +1100 (AEDT)
Received: by mail-ed1-x52a.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso9382338a12.1
        for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 02:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796033446; x=1796638246; darn=lists.ozlabs.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=chvSXZ/s/WKEALYR4wlEWKblxFwYdOOsFD2VQkCeq0A=;
        b=n5mgBzLZVeICqsUY357/lFIsGl+7O4n0EIDXe1OS8eOdnqphZMpxWYVL+qvnhw9OnC
         TE6kRB99iUhgsK1qZicUO0K9yfSL1/fg3I/Q+ZOdeO8XZXh1E1sQcyOd5DMf6rZYk2tO
         BtGMXD1D3A4VB5s/sVDq0GXD8DSNiJO5xc3d6CnhacI/4XoltC4ZNJpMFWmqFZZ/w5TD
         MeurviQH0seqqV1PleXgbrfgcIyD9eoOFRZgm1h6BfB5bKkeeipu1LWEFlA+AM7dhZyp
         hWt5XxM+r1E07/SU51KJ3XF9yZlnL7XUGgQ1ETszDOIaOjLsSi3IQkllMEoJ69bvmVu3
         iByA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033446; x=1796638246;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=chvSXZ/s/WKEALYR4wlEWKblxFwYdOOsFD2VQkCeq0A=;
        b=iS2dFOnGK/L0NAWSjQTYX2csR8d8QQsoL9PhO42RKUERY1u4nm7rpAjiaTZi3Eo0os
         pq8GB+7qI3GTuYDVUFPMfygShxpud9Ly2+QN+8B6DwRWPwN5eeQnF00XZ1+HMYu5xMcI
         tQlSNZawMtdBoedcjKFby8xzp6oUX+DWtBIBGCLrYAZT//gxmIPi0UljO3+NXtvHMFEO
         nJ6EicHIsRPa6HthH92J8uR5SbmHnNGVaK2Zk6kDRNhWFVfsI1LTWs0AKcb2bvqIb2FQ
         ngmAszH+Fw9J3mY+c5VPN9nXbzUKWqm2j0TwEDtI0YXho1RycJvbMoPMjwl//GZd9jMX
         0zcg==
X-Forwarded-Encrypted: i=1; AL+hErFki7rFEefTGpzd28l6YDThfRq2ELYG1dpVMtK0UkHx/x/jkrEe7aBjaoQ1KmYUAauKQv6IUCwj@lists.ozlabs.org
X-Gm-Message-State: APuU4Z8h3vPIFvtsgwHDENaoLA45Fw0841Y5gx03INDUhNaKMhKwXZfD
	j6yHzYR4FNZZ43ES4qfgwv8z38omA5j2Z5N9kx8XEJdUnq9oiwLBva/EIYG6/B1GtI0=
X-Gm-Gg: AZFdTZeCEnLhHt8cseI/i9eWAnnd5+KIKdYYZgUttCR0CihHby3Ij+uYQbarF+zRWaH
	L5lNIjRomjNv9/5ivodzj+PvItjox7dDbxIJ4bUdydMmAHfJhmuIXYoLOFqg+rdXA/2+PLFP5jZ
	QBMdZ9rgkv2ft9/pBYnJeP3NMw2O/qzY9FbeYQzVY7aNQnb9KxmNfFaieIFRVqOa4zrwfuS3TzZ
	ovVkocQe6X7zEH4HOndokMbl+vr2sitpDbPa8VTEYtTx1QSNy2lHimHzFa9ppwtJJ33iBoBSfm5
	VHP8XFlZ3l4kZRTLmb1qjGgG11/8qShHbXhOA3uU8tly0Y9+pEVNa8ibcjkJzL9MJc8L7XLxRXT
	uSqKOszgOMdxjQP2gW5JsY62hNCzSrLr8ElA+5n6bSEWW9R9zuc9hBygHeJWsp0+MBtMF3TsPwm
	LpFujNrjCDVJh43cArMhXtYXGC/R7uBI1DNkAm4qMt8B4/pt+oMY7tAqoFb0GIK3BPwpFqe8TNR
	dPPwEhvqP1kVc8oATBuMVjojQtVNJLs0hY0fK85rHvXEivwiYmMpF2akCxHuLtPf15kEPlYkLvT
	0khITdDdpAYo4sXFQI6yAmd3MjpMuy81vELhOJ0YyKpjy4mHHg==
X-Received: by 2002:aa7:c0d0:0:b0:6ba:144f:ae43 with SMTP id 4fb4d7f45d1cf-6ba37c7b138mr17720521a12.6.1796033445763;
        Mon, 30 Nov 2026 02:10:45 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc252f10f5sm425a12.24.2026.11.30.02.10.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:10:45 -0800 (PST)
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
To: "William A. Kennington III" <william@wkennington.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Tomer Maimon <tmaimon77@gmail.com>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, 
 Avi Fishman <avifishman70@gmail.com>, Tali Perry <tali.perry1@gmail.com>, 
 Patrick Venture <venture@google.com>, Nancy Yuen <yuenn@google.com>, 
 Benjamin Fair <benjaminfair@google.com>, linux-clk@vger.kernel.org, 
 openbmc@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <20261130090802.714600-1-william@wkennington.com>
References: <20261130090802.714600-1-william@wkennington.com>
Date: Mon, 30 Nov 2026 11:10:44 +0100
Message-Id: <179603344431.3767986.8615044740354238245.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=799; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=W41nkT0FTcjCA0nVBKkI769hpB+FeOX7VazBJcp3gJ0=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNm83kuW/eA89ll0wvwMmV+nXvZe1kg817HgHLueCbdmy
 Ny+yWdrOkpZGMS4GGTFFFlquKvF30lqfZk1Xec2zBxWJpAhDFycAjARC05GhmexJ36fy/BoL1RY
 f6Ty/3fhYHWPSv5CrglOr+Mt9sjJ6zIy3Kh7Xvotr2y/j7b9JVlPLZM5AToyTJzFe6N3dNzkzXL
 gAQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-11-30 09:08 +0000, William A. Kennington III wrote:
> From: Tomer Maimon <tmaimon77@gmail.com>
> 
> The NPCM7xx clock dividers are programmed by the boot firmware. The
> driver registers them as ordinary dividers, so a consumer that calls
> clk_set_rate() reprograms them.
> 
> Register the dividers with CLK_DIVIDER_READ_ONLY, so that the kernel
> keeps what the firmware has set up. clk-npcm8xx already registers most
> of its dividers this way. The SPI3 divider stays writable.

You are explaining what you are doing, not really why you are doing it.
You've got a boot firmware that gives an initial state. This is fairly
usual and we don't lock all the clock controllers down based ont that.

Why should the kernel be unable to to touch these clocks now ?

-- 
Jerome


