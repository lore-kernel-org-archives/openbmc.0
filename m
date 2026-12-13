Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F2D606A31D
	for <openbmc@archiver.kernel.org>; Sun, 13 Dec 2026 22:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5/GHX1r
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jndjL3ywJz2ySm;
	Mon, 14 Dec 2026 09:47:02 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::1236"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797122009;
	cv=none; b=ex2sVsISIF6rZdko4hvZmY8Vp0S6ALtk25whNmyqIkeEgNVfIgOMY0JAVyuR2VagJKS0WWBR7vmQz/LCOVUUfRQfB9KP/PHvCXmgv+EfSBE25JlEAjuiVxjHp+OODZoIupxIchYCyStRVU3vWiV0fS1ZVFDo1J7NTR4RnQaCFPED7ev2ulLlSSRR8J9PAzNh0Wom1pmNjt/xwOpEpDy6klkVVB+nB/Xx9zXRBJ1Jp81mVFsK6+V3bnBlpSiHiP1zPv+jnbUjh0PTGevWpWYu96csLWrtrxrUztgQ7acoqv2GF2nuW4WjvjfuWzg+BJxn5YIvSf6zu/bnredtdmetlA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797122009; c=relaxed/relaxed;
	bh=ZeI3q65fSOPXaLFhesp8Z1SwQtJGaNd0weHqCacC7x4=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type; b=a4q2UslixWFtmWbnOlZRSbEBGilJu5dwl706QqbtViXeQqRX/tJ1ZCfwqH/DKr00tiHOlHO7sCDQugB9wLkg4bAaZaJeWW0xdzecY8mXzSrHJODyFKGeIzbdevsIBHRYrh7aNd4XOznhrIE0o7cuAeQDsHJPn+qTUz9gKV+xf7emkHbjTjHFFCePKAf3XA083jPF4XobTI5ryuezYQloTFM/BCUkV393ViRJPp8KDfeb7B2UJUs/1xC1afLSlk3Xt1fbralx+GiDNwrYzlwrThEzZ4zaInL1/1I8ZxcLOSPdvkwKcUcFfFlYf4aVDzRz88EvUD37ghq98WPZxqrZQQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5/GHX1r; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=kapoorarnav43@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b5/GHX1r;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::1236; helo=mail-dl1-x1236.google.com; envelope-from=kapoorarnav43@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-dl1-x1236.google.com (mail-dl1-x1236.google.com [IPv6:2607:f8b0:4864:20::1236])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jn46c3Spzz2xxr
	for <openbmc@lists.ozlabs.org>; Sun, 13 Dec 2026 11:33:27 +1100 (AEDT)
Received: by mail-dl1-x1236.google.com with SMTP id a92af1059eb24-1b62e916f9dso296694c88.1
        for <openbmc@lists.ozlabs.org>; Sat, 12 Dec 2026 16:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122004; x=1797726804; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZeI3q65fSOPXaLFhesp8Z1SwQtJGaNd0weHqCacC7x4=;
        b=b5/GHX1rlVLoh/yDC3pXkMOfB9HOClw/WLd5Q2YawLfEw1LpL0a9gxEY++j2rkNiBL
         dIYqRyDOCUzwLZLEwepntCJ7YygTnWXHordg7E7A3b5tiJLvArMOBZ64TKogSEorZ9Vu
         XPZPBp6J1j9IKEF1vIG2eplOsIKv3kkBLET7CYPWlNbvZVmvgaANaLYgh7AParzZco5q
         w4brqGXVt/Db0GyChUJYqdsj2r/Lc6yLKfuu/nbzGxJ+XhM0+ABE9v1E9LaTgU5jGu92
         EXf2DO+cVwUUaI9lySSavx/wOUq9C6ALaHEBlOUDTybJkncDUOzPpAWfs5XW2fPWXgnk
         K0sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122004; x=1797726804;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZeI3q65fSOPXaLFhesp8Z1SwQtJGaNd0weHqCacC7x4=;
        b=p2hf7FLlGOht+/NW6CWa3sphSrtk7PcW+IP7OWsXYTUylneC0AlJzva28gFTRHHPWz
         9NHqmYcHM84N2vs56L8RGZXPiRfCyKNkHCc7WHd05rAXek+JNoSFXkMfXi2+s1kKw+pJ
         V4oLfsFNcNkxC14+wC6qLxtiPeELZQIc25xwOPSF0cAX8ispm2VThnxyg/w3XW5+Mz0S
         Ho/lJt2wT8kqzMd3/Rgiu+Y/2PLDKHiLK0ZeuDwwVTvwiUVePXBShJ0vyU6gML9ITpip
         Tol0da8Yg66XH+ybvQde9Lo0XK02zcepw/EjEbBIfqxPUyTYmp4n5MxMUz9XUqZymbCI
         xe0A==
X-Forwarded-Encrypted: i=1; AL+hErFE56lTfkF967fT2a0S1C55cevnRMc7Z8X9tlrU4A6fUHzyv6qx5i4nXyaHuuZrx3WN+YFYQzLr@lists.ozlabs.org
X-Gm-Message-State: APuU4Z9ZEFbodePkOIkrhFu5YDYgEaONgzCb3Xb37q0JmiqSvJzZm++e
	gkXteIKZyVy+6pQMVemEep4JjDM8/lH2pYtoJYi11K9o4w2YlEk5me/0
X-Gm-Gg: AZFdTZcyUwPHQ+yFCq8BJs1uKfAn9YrZK8PfX0Mw/AFbAQgKRSy2Mp+03ZkqRRqN4Wp
	4gKQxB5peNoC57waCbXkdD2g+qZpoMhFzUWaYagxxlwr1qTPjc13OOnedm0zB72dRcBr1liCMhc
	3Fu2NHy30ZoCUcCSZH3G75GcVD0eSb1heFv7vccfGIG/StmOjqfQlcwnvz0y0qQBeZm1PwkhHlX
	BYLZ8KYvP9GpDldJfh+9K3/PTUUAXpslvyLvfnF814PiPXygVB7O2b6pjWnhX+q3enKJjVWpHtg
	YANcjtwhDWJP4AO/Rg4LFXUtc5DvFjM0cWRefl6PbiuNKmR3fNgFVGhZzFUJpST+GX1sDmxaUAS
	4zEz534M6emlHBbPKo22iGRNOHeH+OvJj2i7JDKlnjJd8/bCb4QCW+FD6/IFhDI3JcCdCRx7oWl
	uKvZ05JvaRXMQTtsnA0YkWQ9CduDfcgIHWgFT9SE9fz/TSJtA9raawcsjKvvXn9sdj2lj1IeUv+
	YT+LsSVUwkjWYtiBIc/0+W/qnt4uLY3CvQSJI8cc/TlYYB75OJRf5C1ywfQd6yxd6Rk5nmR3B9D
	5Wb8iAEWbqRH/M2QmSZ6TLxs3hySaHu5wh4iZgjyLtVajPwgqRjENqz7sFDYym0fiC/5lYdwSxb
	aNP+AUBJRkSswAwi6lAbLvG6APlQNSp+2CpEEGZX7e6GQlOX/9YxO0695lo6/EVA8e4cO1i9nB2
	FjVWQglNSr6qJMC+BJludyPWjZbObpgwFViDZ8BWc5irPLff2TsaRA5PqsAi+suLA=
X-Received: by 2002:a05:7023:a47:20b0:1b6:15cc:b81e with SMTP id a92af1059eb24-1b62532bd9fmr1393417c88.26.1797122004461;
        Sat, 12 Dec 2026 16:33:24 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622123a51sm11449084c88.3.2026.12.12.16.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 16:33:24 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jonathan Cameron <jic23@kernel.org>,
	linux-iio@vger.kernel.org,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iio: adc: npcm: initialize the wait queue before requesting the IRQ
Date: Sun, 13 Dec 2026 06:03:12 +0530
Message-ID: <20261213003312.225414-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212034854.2883955-1-yuanfuxie@stu.pku.edu.cn>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 11:48:53AM +0800, Yuanfu Xie wrote:
> +	init_waitqueue_head(&info->wq);
> +
>  	irq = platform_get_irq(pdev, 0);

The fix looks right, but please put this next to mutex_init(&info->lock)
at the top of probe, so the basic init stays together (Jonathan asked
the same on berlin2-adc). The commit message can also be much shorter.

Thanks,
Arnav

