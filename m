Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89734606A325
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 21:08:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLAQwTZy
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdc7b54B1z2xQr;
	Tue, 01 Dec 2026 08:08:27 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796072907;
	cv=none; b=LxOkOo8pG7Gt6XouCURiEe8+cnLFCsqfkTdjCHo6Sq086e/Wk1fqc2LFBuDE6/yb4utykhgQNyBd+RDNDYhHlsbaMOA446wh+pV9jHsvU1Z2BOD6uIp2wqoJgMPDfOUjgvtDCZKqWlAtUL8DUKuBspLz1SJp1kier9f48eGKvaJDgaAnin1ERncKT+9RiO3Xmx4ikMcdFabNfI+25Wcgz+gg1ehla6mE6xmEUDPOxH5z94lJ7ZpPdotITNI2UmOY5/EG88SLmvzub3HnxeWS8DtaB5bkVRGUtmb4lPMBbi+ISvfPMjZeX65tHb/f/hQWhl7dgmNxVAiQ7sD4Oh/VYg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796072907; c=relaxed/relaxed;
	bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=kSu0DjmiQ3BXT7SjL5uZVDqWUy8CA3PsvAlxnW3DGeVt0ckrbWEg0MmaTK/Z4C+6NFXnM6FR5+fU6k8rtzdd7+9WIbnr/xtZuYQqtv/sNPJl1YyO8sxL/P4pgzFow4e9yjLIQuFNLNC0Kbwfvb7UAEv+DJA77/C/pjyg63+kh5kEAE/0BKMnmAY7YlI3ZIp0syE4LJYnI0qrEJEO/3QnsjrHsCZXGW252SwJJoYT9MRKQqNe+H9LNgtspq548kgUbKaklZy1DJ7NuKNqyQjXLOr/EO4D3L82CjZ0B37T0CM3KzcZhA1+XrS7mO0FxuCa8tZixsRzUs6Cd/hJj+kpLA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLAQwTZy; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLAQwTZy;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=linusw@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdc7Z4PhYz2x9N
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 08:08:26 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E3F83448A9
	for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 21:08:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3BC51F0092C
	for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 21:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072904;
	bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NLAQwTZy91ZaTPBuXwD2fB6qLmoOapO7GJZ/mLD5c4fz4xi8kAgkxLxUJeEjQTbY9
	 607Chl4uFZH1DgmugiYvapJtkW2Uz972ItEy6HTUuSD7ah/Vvh6fY0OgZyE/MELC9t
	 LiCrOLKpTWSEQdT5gxpZszhM2XLGEHYsB5LyHuEw4+RMRpoLp5ObuW5pFs3eLFPGcW
	 dD3T1/oBiffi5nfmNgY+94wzf8KHijgJ8sDk9CRPm6514hWzFpj6U9xZOnAmm4a8X2
	 GXES8yvPt5BjRNiGyAsKFU370+684GsdzlifKkLzQwQ1tmyAulokDn6o+eNuJXANrY
	 Biv1+Ra0y13xQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c14a204305so7355139e87.3
        for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 13:08:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHViFVN8i7i4Kuv/Rk/Eb2IRDp3De9EoDR30g9YPOFQKth2VkK8sFj5LpTggwmQqL/hS2VxEQJX@lists.ozlabs.org
X-Gm-Message-State: APuU4Z/jJ1Xv2n2j6TStgWbsuNTXDBd4MT8vSxZlrb1hPTFJWtYr/ga6
	A/TG+XelVhNWN+r8z2+3qCmw/5YQUY1UzZ1Ja1II+6CKLVOeLkZV2wvyZLAuFvYHM7nE4qHuN44
	QX1If0FFbAuFdBIz0Kxoh3kdFXqRoFYs=
X-Received: by 2002:a05:6512:a8d:b0:5c3:5f67:8971 with SMTP id
 2adb3069b0e04-5c35f678a2emr491492e87.44.1796072903518; Mon, 30 Nov 2026
 13:08:23 -0800 (PST)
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
References: <20261127140602.2790001-1-lee@kernel.org>
In-Reply-To: <20261127140602.2790001-1-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:08:07 +0100
X-Gmail-Original-Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
X-Gm-Features: Aa3M54qfiA08o3JNNf6kWjU4m8rK_5zmtgJTscydV7EifdHjeKeSMOG0b-4IiIA
Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
Subject: Re: [PATCH v3 00/12] pinctrl: Fix memory leaks, OOB writes, and
 resource handling bugs
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, =?UTF-8?Q?Andreas_F=C3=A4rber?= <afaerber@suse.com>, 
	Andrew Gaylard <ag@ffroot.co.za>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, Avi Fishman <avifishman70@gmail.com>, 
	Benjamin Fair <benjaminfair@google.com>, Dan Carpenter <error27@gmail.com>, 
	Dvorkin Dmitry <dvorkin@tibbo.com>, Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	James Tai <james.tai@realtek.com>, jordan_hargrave@dell.com, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-realtek-soc@lists.infradead.org, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Nancy Yuen <yuenn@google.com>, 
	openbmc@lists.ozlabs.org, Patrick Venture <venture@google.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Tali Perry <tali.perry1@gmail.com>, 
	Tomer Maimon <tmaimon77@gmail.com>, tomer.maimon@nuvoton.com, 
	Tony Lindgren <tony@atomide.com>, Tzuyi Chang <tychang@realtek.com>, Wells Lu <wellslutw@gmail.com>, 
	Yang Yingliang <yangyingliang@huawei.com>, Yu-Chun Lin <eleanor.lin@realtek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Lee,

no point in holding these back because Greg has said
we must fix these and so we should, so I just applied all except one:

On Fri, Nov 27, 2026 at 3:06=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

>   pinctrl: single: Free pinconf settings array with
>     pinctrl_utils_free_map()

This one has a nontrivial merge conflict and needs rebasing
on my "devel" branch or linux-next
whatever you prefer.

Thanks for your efforts!!

Linus Walleij

