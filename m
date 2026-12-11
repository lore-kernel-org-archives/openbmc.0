Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214D0606A31A
	for <openbmc@archiver.kernel.org>; Fri, 11 Dec 2026 00:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qRtE6b5S
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlqxz6rCqz2yVP;
	Fri, 11 Dec 2026 11:21:43 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796948503;
	cv=none; b=Afj5E4IIb7V9NG3qY5Eye633QAzAOk2W/agyCh/PTnM9mZx+RXT7Vwu5OMqG+zpPX2uXetHaGSnAM0sURyaDpK4vLlqg4l7laajP23eZ95wOJnLj4aHmtuPBL9wn4jDjfSKS6fveCsh0wPYAj+M6vJ7fgXAqqUVeu6PhPAL21q/H4de7D1ZBgi9X6Lz0M48i92f9CIHlzVfqe/D4xHjh+eeeNghQgux3ULDmHhryq9YOTMwJ5//cclQ4LImvCqh8dREJgzgWrkcnu3JM3zmCsVx5703t0FTgNUZfoJ20ELj2fanfMvVL5jMTE7nLcl8TuVY2kA7ORvnqW8sqDD8G+w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796948503; c=relaxed/relaxed;
	bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version; b=BQ/RRNH7VjnA8dfAtJQGlHt7nkd1QXb1JbL/zXT7eGhaf7KM72Zg1uh7b8Pu8iAZhWhdXHCcbWOFkwmVUz1RvNbe886UZOnObuDSNFXDbutuTxsgrT+dB7gsi66mK1ibE2rQZvk7zSTuxfQAR7wVmywe6I+TX8aV9YbGtCgeGtfY4jh6n+Mgyvwrdzs3544reZ104epnM5rk9AvWS5YvStKv2eo354zAqKNx/xM6RaX86jX4el/XTfA/i+Ot1QiH/9dvh/lbDSBApl2IUzSJUW9VMEl9IQA2t0YTJsur9Fdu8karf3MhonfBESepaVJBsgKcdGxVQvl8otesqftDuw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com; dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qRtE6b5S; dkim-atps=neutral; spf=none (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org) smtp.mailfrom=wkennington.com
Authentication-Results: lists.ozlabs.org; dmarc=none (p=none dis=none) header.from=wkennington.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=qRtE6b5S;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=none (no SPF record) smtp.mailfrom=wkennington.com (client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com; envelope-from=william@wkennington.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com [IPv6:2607:f8b0:4864:20::62e])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlqxx1x5Lz2y2f
	for <openbmc@lists.ozlabs.org>; Fri, 11 Dec 2026 11:21:39 +1100 (AEDT)
Received: by mail-pl1-x62e.google.com with SMTP id d9443c01a7336-2f03920c477so2336925ad.2
        for <openbmc@lists.ozlabs.org>; Thu, 10 Dec 2026 16:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796948497; x=1797553297; darn=lists.ozlabs.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
        b=qRtE6b5SBD1KR4CQY+DJxOWkD0by1XaoIRSCn1paDdj8sS0kbIvQ/GF+Gbtq+s9n0b
         96ENRVg17uto7h7CZ/Uf8JUEzTjz4pdGcSzZfiuXrP6XHJCqaIOaW4YMwVpyiwdzfgAM
         8cyHBXDywAzwv6g+7ACkswBI77tHQ4O9YC9wEgssXrm0oQ0BVFXUCOjREOSwQvBjAyA2
         jOSa9WT8gnagTUPyJ0z4scLAh3p99RJttXrgw5C243d4tbuSDO1FsYycbTT00t47geb0
         DcqoU9WsohPwvoqnr2Yzl5glaM4ihxBd6+sDNj7bLwo7VIgyIj0dxFT6fBLh7PQiiNuI
         vz0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948497; x=1797553297;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Bb4C8uqQZ0s5w7sxirLap+C+vNbQ0SoM4rzOThr+No=;
        b=Xg+iSNmyJ5zkVyplXxxsHXTqRZkf15IJksw1vhQ4JQu6vJ7RTVof4GZIH02/+tTOvE
         fYdv6PcDXNu5sPJ2khrSo6XEPpy9SuvML4tjti23yCrv0ZB/MnRpEP+SvgKX8xwSPKPA
         Q69IAHEE5+Xn0pu0rD+51w93nrCxgEbWxSFS2Q3R8SW83W30oUXGJ3v75VkXLooaYy4f
         qT1ReVPBtCwgNmH8DXsNqfETpbFkLBqG9Pe43NfoHn2ncCMow1AeLqp1DDQUdKL2JNEF
         ruyFWu/rjhCU63Zi/L1JvbNcu9klfxVIKzpIipRKiqTXrUr5SFc6+jwO2TaJLRY1yzyb
         SVLg==
X-Forwarded-Encrypted: i=1; AL+hErGMqYLQIItirz90yh1Ck/s+gCh7tjulR0RwBjHorV/XM6aDJtbCb08vzSWCivqhWLFf631o/7xp@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGps5QI6Vx0vgCwq9jokh6aGsCfxfpCFtQ/KYFqktCmz92nma62
	SRVFfaBpJdoJeZEwUpvGfq0xBYZcs1AcWT3DtgAqVHHEJQn8jLv2HauNvH8t00B87dg=
X-Gm-Gg: AZFdTZcInw5gp1l9rKoY5M9k2sLqvEBx0cwSRYlOX1g53n7sFV5Y4U1W6l3uvr3Y1Zb
	AipeZJsqF8bXCdunAVp3rG6lgQw0HdXtqHC+oYWCY9GvdsUUAvTiWN2o9yu/xBgJV+mUKmA9HPv
	bePTw0eiO5eHr87DrDUm36sQzPpcRbFmWi5ITaDbTG2x5aFohgkOBXHPXKIv4CCPnL0xp64PliL
	JhWxCoj8O3jivS3QCacNq2+McLl0Kx/9KskP6emXRu+EIFE5IUamBbz9B+lKcH6NfvDFr1p04Pz
	cypWwYwH739v5glA1Ib4xytpdPJdUW3dO3kNlevR6BA6DNIKyw9Qdqd7fsfFwpv8cGvMpHgQHtA
	fnfH3nmEP9EPlF0kMCJnRFttwEjykAHNCKi85EEk2GrP7a1Hvf8Vaxi7tctD8WIkG2YiryjqE5C
	YGAuqDwjI7GX/NCXOTX48WKMeWrXJmv9ZdySkBcVFRmJJCyFeoAvEUbeLelUplRUA2gH/aDmRwd
	BWt6XmmBvYKRzrdMq4kcdMuEOZDNl5FUQ/IbSAcaH5HJFlOSGbUvJnA14DKfIak3nc4ikGeEfhm
	gFolqC+1xpMaPIAYftQ+BI3tmwIDGulO9b6c05s1TLdxhpyg7vSpusUCEFIJXtT/iZHF8PCsLYD
	57CRI7uGq84DfPQ==
X-Received: by 2002:a17:90b:4c0a:b0:3b3:ec88:72a6 with SMTP id 98e67ed59e1d1-3b8ba1c6724mr694945a91.3.1796948496844;
        Thu, 10 Dec 2026 16:21:36 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d04d7sm3523245ad.7.2026.12.10.16.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 16:21:36 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
Date: Fri, 11 Dec 2026 00:21:35 +0000
Message-ID: <20261211002135.154006-1-william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <axlSj8mIi4w2cTBb@mail.minyard.net>
References: <axlSj8mIi4w2cTBb@mail.minyard.net>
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 07:07:27AM -0600, Corey Minyard wrote:
> > +			pr_err("channel=%u with too large data : %zu\n",
> > +			       channel, data_len);
>
> This should probably be rate limited.

Will switch that to pr_err_ratelimited() in v2.

