Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD77606A33E
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 09:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=IhXA1SKN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jnvLR4TVvz2yjg;
	Mon, 14 Dec 2026 20:01:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::134" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797238895;
	cv=pass; b=Eney/V3BHPInWTUapi/jQbIeyPvarEJOkz261sq9G807Vm77OgBYezafCK6NJ9GtOBd3TV8W4gEgaI9HJlOyjmJQ1o7XC7FeWCS/f4/wx23QshRoKL6S8L4TtZgbCPwDvJjs5eeK7Yw34EHNO2XOZvZHhKM4/yFdSXycklKjn9M96kgOkPupo4oHUqgPn9w0mZ3/HyLPpjU8DXZ9fa7nv/LkQdi9SXPbxphH+RSqKeUr8wk1asArlCAWRmLDmytlbL/sdI/Cqr6kZN8AXaCycUW9qOprzd5DZXwNG8x+ukneU0ODl612eFIEb5a1yHwVOJPZ6g8oGmHwNh4B+FpXvQ==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797238895; c=relaxed/relaxed;
	bh=jQeeMfFn7lqs3o9sUMf593lrCSUu0OyQaJqEKuo+VH8=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=kUxoqiABmUuYvOdTxUBBb3p4TKTF9nqOGhHn4fQNqKR2pa6PRNJ6aQxt+23vBXJGE8BteoJPv99hs3EfakHpR68c1WzXNV9LGZwB4EGZBQWuF/rK88HcUKlAZ4SOOIKpX5h/+CHqn47wOgZGG1VGxma2lLP+ppvkTvVNBSgSpGVeVLHH6Z5s4Mnuz1Ljjaedc0qXXypNMzvwu5beZvmP2cM4Lh37GXDkbXZU6xjke8stQi8foHsWs+c8/hoF2I4FH9c+2luCI2Vdw/qQJMQzjklMH5T2IIVwf0/MBJSYpd5xVTtxOF+bI9J1e9LMDVtHRk2Xrt3Hn8D0w4aCjazUeQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com; dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=IhXA1SKN; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::134; helo=mail-lf1-x134.google.com; envelope-from=alexander.hansen@9elements.com; receiver=lists.ozlabs.org) smtp.mailfrom=9elements.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; secure) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=IhXA1SKN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=9elements.com (client-ip=2a00:1450:4864:20::134; helo=mail-lf1-x134.google.com; envelope-from=alexander.hansen@9elements.com; receiver=lists.ozlabs.org)
Received: from mail-lf1-x134.google.com (mail-lf1-x134.google.com [IPv6:2a00:1450:4864:20::134])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jnvLP4kM3z2xqL
	for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 20:01:32 +1100 (AEDT)
Received: by mail-lf1-x134.google.com with SMTP id 2adb3069b0e04-5c37939f91fso2391704e87.0
        for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 01:01:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797238888; cv=none;
        d=google.com; s=arc-20260327;
        b=ADa5jWFP7tkUhC4/oDEx73K3e09bTPkngJeq25anUGuzQlheGWdko4c6PIKKW3TTKk
         N7i3SM8JQg/8F1It3FaNVBUh+WvGcdiY7leUv2PxUUBgNQGFYhL1MhlD7hcgNzpA2UaO
         awM6iVjny91W2PUZxiNG2WXs+vajj1tOqCWiETp6IRwoYnZaYSoTWTWeFZlk71ODtTCP
         R6tcb7Anxs+lMDkrUirXVFVoEN0Q1SDoysFu9NyZbzoTNscssD6xKz3hENwfkWo6j/9w
         6o4T7f/mRMCtePzplEhVNvmvQ98Nuy2JkVeUl4ewtFvEiKG5rwj14i3RSgYFUcvBoV7T
         MqRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jQeeMfFn7lqs3o9sUMf593lrCSUu0OyQaJqEKuo+VH8=;
        fh=/PDD1hiCU7q+yzGXSOYsOWH59YbmkSLr3m8gQ9IeTsc=;
        b=MI9HtV15XCDgU7Fv5aff9aZbLpXGD3bsx+fhWTlbwvvrLlF5F1PimNmKN64lrKMJHN
         XgmKi9H3hqoiwkYAjDjY9kwG5Km9y4Cf4rvRpLIAqMq/XPiPiv/EN7cr0W8g4d88kyeL
         BxtuIjqi/sjsBiskp8gk7tczvT8CmNss5xsvkfW0meSj7ey0dGQ6upNHvaaR2uCTjGN8
         9ImXEkNbDI/BPXMOAPqWlxR2Ar0PHmrYrEYxUnxk0uPjt+BO3VEtn8xvpDYi/zbkep2N
         9+Q78Y9DQfeXaW2k/BVEZiBMEcDs5dr6eDBmVNLTkSna+8hzMQMdoESlxWGv+gNIdbY9
         ZOJg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797238888; x=1797843688; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jQeeMfFn7lqs3o9sUMf593lrCSUu0OyQaJqEKuo+VH8=;
        b=IhXA1SKNTyZzyQtleHdbijNuvo5P6KMD19wGvYrhCsa4c/n4mQL3BHtMRzUzNkCWn9
         YNrgSDV+msR9rNl3itZ18JKkgB5mnFXog5Cb5zGubVNxbUs05TPIA/4eJdjl/TutQtFH
         AI02wmuYrjdngdfuNcjpGsHgBZ+ZdLd1dLR2DtvBJZikqGnVFq9wdu1k1XeEC0IQ9c+X
         GtjRu4QM1BhwYdvzI638KDJRfwecqck0hZATCIxbCsCaNvaJLLgK7ER2IwyI/0nLb4ui
         6wq2DwdvlSjAcBvCHZkWpkaiujBnJrTLeh5TPtg1uGGYxMTArRKrHKJXwsh2+hrgd4f7
         Y5uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238888; x=1797843688;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jQeeMfFn7lqs3o9sUMf593lrCSUu0OyQaJqEKuo+VH8=;
        b=ZZe19edYbY/9GNCmQtH0QJwnk/img3ki+Ux9ViGd8l2GOaHWrFwIAA+NWYJCoOQe7n
         7V/SgHtkMo2zzcoi1onTnOr1vrrGG4a7aSmfBliYjSpXcWDE2O93UPdTBk1oo5K9/ifb
         0oc8jfyJOs4eOmLWIFLGancLLLMlFWcoLNS+dsYG3EG+Vkxj+fxhVM1kNsafddCnOgBZ
         H7/BPAPAtXrzLvn4S+Rm9BA/4Ta/dKmgoP+Hct0pS6RaaR8CXqsKCGGwBmR8pk6OJyDK
         MveVkGZbKq678oQEulywjm4RySESYjw9MQnd+R+ABZx2UOFNrHLss1kl0TulPzf73bWJ
         iOPw==
X-Gm-Message-State: AB4q+uH25s5l1eStJ1REdxa6KakK5RPtkQ7F5Rkdpwsniv5iMBN0e+WP
	GhonrIibP42BhoafS/9yHrmokn69vsnDPgsS3zOPNZkeO8UpMT3fX+YStWhrNK0A55PUSazawTc
	LmNFyCMUfeNJFJV+J/wrJPmROtjeNQZTBz2WnBBN6qa74LMVp0oM8
X-Gm-Gg: AZFdTZc37DA1du9kslzHHiANTZwb8buVs0z+RXuLIZpppHgWnlGTf1nvKSRPlv1xlI8
	GUNfg5f9HU7JX09rL+Rovrmc8xY2Z7Q55LjRKnKhn/XG0fJuAwc8n1um4w+tPFKMC1AB/NpPtHF
	4xlrWT+nPqAm/MI+Y5sTGDL6+ovhOlcTh4CJAhN6lhOa5kDnxsKHJMVX8x9wkLwULAezMH9o4Ge
	2dhoSbUntisJgxw3gEP7UYZ3J/7jY14M8/9Y4BRKPqFaTQW+9XCjMBYBWcCJ3QnN+PuaFpIYohV
	vo2gdU0t3zHxwuvFUJ1haTon0igz0K9a8rVm+sZ5nCACxhi8zm+FKCXrIot2jxi1EXpoNXce09y
	Vwtr/JuH+vDoZkaUURaHFxt5/l7g6JB3XN8VFEGqXENOoGAumXVPJFMVoS3mtLqetPky5Xv1M6g
	==
X-Received: by 2002:ac2:4f05:0:b0:5c1:4ede:6fcb with SMTP id
 2adb3069b0e04-5c5128b663cmr1174369e87.8.1797238886416; Mon, 14 Dec 2026
 01:01:26 -0800 (PST)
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
References: <9716bfd6c819b2fbd2efc48c912361ec363f6f5b.camel@codeconstruct.com.au>
In-Reply-To: <9716bfd6c819b2fbd2efc48c912361ec363f6f5b.camel@codeconstruct.com.au>
From: Alexander Hansen <alexander.hansen@9elements.com>
Date: Mon, 14 Dec 2026 10:01:15 +0100
X-Gm-Features: Aa3M54pZ6Rghg_ofVi_5AWgJBOfH8usmNkaNlz8kwtukCG2fEoivfwkM10cNXtU
Message-ID: <CAEr1sMuMH_4c6tZJOK-cWPUY28-Z2vgy4qr9f8ZSOkh1FCfyjQ@mail.gmail.com>
Subject: Re: TOF elections for 2026H2
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: openbmc <openbmc@lists.ozlabs.org>
Content-Type: text/plain; charset="UTF-8"
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

I nominate myself.

Thanks,
Alexander

Am Mo., 14. Dez. 2026 um 02:00 Uhr schrieb Andrew Jeffery
<andrew@codeconstruct.com.au>:
>
> Hello,
>
> I'm announcing the beginning of proceedings for a delayed TOF election
> for 2026H2. Deliberations on the lapsed election can be found in the
> following TOF issue:
>
> https://github.com/openbmc/technical-oversight-forum/issues/69
>
> Members elected under this arrangement will sit for a shortened term to
> minimise future deviation from documented election processes.
>
> The roll-call for 2026H2 is available at:
>
> https://github.com/openbmc/tof-election/tree/main/2026H2/rollcall.json
>
> Three seats are up for election. Currently those are held by:
>
> - Andrew Geissler
> - Ed Tanous
> - Manojkiran Eda
>
> All 3 are eligible for re-nomination / re-election.
>
> Nominations for those 3 seats may be sent to the mailing list by
> replying to this email. Only those eligible to vote may nominate or be
> nominated.
>
> Nominations are due by Thursday Dec 31, 2026. The election, if
> required, will be held for an extended voting period from Friday Jan 1
> 2027 through to Friday Jan 29 2027 inclusive. Details will follow as
> required.
>
> As usual, disagreements with the rollcall results can be raised to the
> TOF.
>
> Andrew
>

