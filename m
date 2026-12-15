Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCBD606A329
	for <openbmc@archiver.kernel.org>; Tue, 15 Dec 2026 05:49:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3HiCzh5
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jpR2V0gM0z30Vb;
	Tue, 15 Dec 2026 16:49:38 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797313777;
	cv=none; b=cVVKOUd+OZ115HJwXIHGpeYz2RvzrcMDavsRpIO9nhv9JhD1B6W6/KBGqeaM8HdvTiZ8um1SKyHEfjtExErLgjqzmdmnwA3NjpAvjA19ZMLmpJGQc4lxN9gr9yYFw4UZfonZLmoOaMgGUoc7c76F2orTk6yjhoDZQTacWx83H6RmnCgWEsS3gX7/wYmDymRLdbN4JRRiYgAcO0WC3/t5rfKcRx1cdCl9OiOLFmcf5z7bBQ5OUj6uuPbeshYrXf5DtXfBpZ0BwxIxxnZdxiAEzrXYPIwKnITpXQaOHEOpXN+bv8l0MJMM/asmOfbt8eSY7yRF7VOBTvgqOYufhkGWeA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797313777; c=relaxed/relaxed;
	bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=cGmwSHPBRv8tpFL6TxY6PVMr/6kuNomsiOQ7C1W6tFkdBqlJ4w/ikwrIzIlked1sP1VG1sXgURVWk1XhlC4Qg8ptfMWlVpBg1aUN5gfj7O3b/lZQrXhloHJnZ5KNtJUY9rkXl+c5l3mA1jOcXEtzbVsvUxCS3uAA6/7B+crKo1C9bF+2jf0jclHWVlovkhRiW++pT1sEZFt24iKmrO1Qn6c6cUlrT1/Kh43l0HsDnTiLo4A42PmBLWLk8qm0PpLZFPnuStUGL9UdiFL8MOgGvztUByzHgLY/PqOiRnep+Rpa3Nmvd3Gdb5QOiTrdRuD+32noL/6iIplj1KXvuBeKhQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3HiCzh5; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=ychuang570808@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s3HiCzh5;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=ychuang570808@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jpR2T138Cz2y2b
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 16:49:37 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f4b1592265so2386065ad.3
        for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 21:49:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313775; x=1797918575; darn=lists.ozlabs.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
        b=s3HiCzh5KqQ+wOa6laY7VOteh0b8hvo95bSLIbRBjAqr0ZYDA/3ylh5sfjjcnSt7VT
         XNv73i2x4zL/+lwi6zSFnDBlv2wqXHLCAQ8tEU0Vc4cZ6KveVNjvHPAK1H+KXv6tUbs0
         i8zJwYiqOWPxq6OVKc65IJlk6muaKp93B1qQSTCLOU71kBQt/wEG4flfmcrr8cv3CqG+
         QTx1w5iQ9sPtsMzhrJJli4e62pBIJT8UflJQLY5fL8xoDObhjmjhst7FBxQX9LTmG5Rh
         cRI5ywrp9lIsTWl6YGn2PMcl3daB+KUCOjueeqisE5mPIzgUbsvlaKXWRRXfF8Xpzbab
         DtYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313775; x=1797918575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
        b=XB7LsS8utuIoLtcCwcFkaeJQYYXCjs+I2U/EohltdQk0XPrmQjsyQ0XLqZ1SGfC/Je
         j7oCSc8Ir1gSDdMN7cZ+pcMChosQtbUxoj4ts5mqcPo6C1k4qyHchzy3cqH7RZ/5F30C
         Zsj1yD7ziGuZ88DE68LCj+SYTz1r1qKdeyJjTsyYOQC9NP0C7ucF9qRR850O/4MGqDlT
         Dd51xXcYNXvPHQxxKGHLvNJlMIu6Pz8K044gs6cu5Svk8XkcJPTtrQYfxmg7cZ7dXyLv
         oIgDL9XwP8qvuayrPADJu7+UkG+RBopdxhve2w98AGq/SPw1OHG/X82e+BZ3K2/QVOMu
         uKdA==
X-Forwarded-Encrypted: i=1; AL+hErGSB0QioWZ7AXVqu5oKS7ZAKhc5J7je2j4w00bSYYIhhJN69wxQ3ebkFYj8TLStgQSqKpd0RcQg@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGEn9wE6CGb74sGT+dhmZtYfEgmdxZcdX2uaOCdnu+eyQzQH+FN
	T4hJEPWB7PoqzIFBETICw2tVSOxCJ2nNjZnwgl/owE8fJNruksZhnnzY
X-Gm-Gg: AZFdTZfPm9Esypc+ykidtbIv/bGJI3ItSNOqKPH1maWSYgXQVwGqpXThwVkLTQVV8Mo
	MbBYvlpA1rkvBm6h74tYSV11NvtuUTBMucTwQTSCNAvhqAxWUkRdRp7vFggXa7ruh+jfxrswvno
	BuRYQe76FQs/gzvnY2na25YdMpmXL1APZu4UMYRdVw5qYR+AdguLoKsXa3Mao2WWLLCzgdzL01F
	q4PuZoAG29kDw7QAlt7tcEI2EypRkd5dT5QQQCSx5iYG6OOi5tejM+cun3/mSHhDpXm3+wwRB7B
	7D6P8+4x4/1qf5xtSpytTdIQRNFxdAEbxt5cyUzKX9YlZfo0AbrfyOA0M7HykuwEnQp/aTGyhDF
	MiRk8hvCV29AfIVnCvHeL4dj5aZYlUZ64WEoDu9p1oFoDttEIzfD1PkKJ2MrPhOOMQCGPAlYgoB
	3xP/KIIb0U/3hT3c4uuCnCNz+vYUFgnPn1yjvtWhlyK27/yeIpAWvGK6QgaARBoOOc7qZ5Au4WB
	8x1cmZJNRz8bI9YWTi1yS0sI+GvNaaZq/l0XPheC7WeW+1eLmkKJUOVtzAS8YpTCOCalMkN00Lv
	XjsFr5cIA/iaE51bTxeZZlK2gnzPsbysv3uI0qj5iSrFGZh62VtaNKjyJtxKbrhSq9nxxhmZZkC
	Go45aLfCv+HBxJHqI6eNLhF77cj8zm1g=
X-Received: by 2002:a17:903:2b04:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f5047b977dmr7823435ad.64.1797313774836;
        Mon, 14 Dec 2026 21:49:34 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ce8f6esm6623755ad.68.2026.12.14.21.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:49:34 -0800 (PST)
Message-ID: <3b4d3edb-c57f-4ac0-a4ca-76e163b05fbe@gmail.com>
Date: Tue, 15 Dec 2026 13:49:29 +0800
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
Subject: Re: [PATCH v4 2/2] arm64: dts: nuvoton: ma35d1: Drop HXT clock output
 name
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
 <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> The clock-output-names property is not useful since there is only one
> output clock, and the naming of that clock would already be clock-hxt
> after the node name if we were not providing that property (so very
> similar). Just drop it.
>
> Clean this name so that both HXT and LXT are defined in a similar
> fashion (since from a description point of view they are identical).
>
> Another solution could have been to rename it "hxt", which would have
> been more aligned with the other clock names. Sashiko complained that
> this could break DT compatibility with an -EEXIST error because of
> the colliding names.
>
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 1 -
>   arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 1 -
>   2 files changed, 2 deletions(-)

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regard,
Jacky Huang


