Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD00F606A339
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 14:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/r0UZ+i
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp29x5gWMz30Qv;
	Tue, 15 Dec 2026 01:09:41 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::331" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797257381;
	cv=pass; b=Es6j0b2G5Xt1T6gfTuItkxsVpXdTOfvMbkES1rw/b3IKTbGMEZfcu249uunimWCZZMiYKYBp2FH4W7EfI7mootCnPukeZ9jVeZk6ILiVpCUGjtmydfIIKUXxQ2/ZRn1Ok8pD1VzlnxnVIcXYuIkCB86V/xveMTPd1hZQlnCyUwJe/zTwNRr+zwjmE8nFX2AQJ16S+qxRbWmwOz1SgH1gIP3NlaUArb0xnzocX63RD3nEzNQ0X0XwTifDtDgx7UTTDb61ZmGpwaXCCMx63wLbLPK/XosVuS0BEfE2WulOCpU5I595O3XTkESrR9JIfJnG5v4m/5+Rj7iWe9yEx4w9Xg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797257381; c=relaxed/relaxed;
	bh=09SVYn5/AFdUwJunBlCGHp+prax9Q/O7tHSc6pV3kJY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=eub4mnCjAugpU7dcpwqO05IjDqRtVolaZ2M7haJoU1JDHAqEfMvGK1aT8vmnS/0+N42O3gSYU4nyu25hT2esGphBWvBmEapG6zZnl/zP+IQ0Q4lsx+effR2h2r75zbKoUaksQ9VqonUi9Jjknh4VQsVGCkhonzgloaEA7Abzd+gLvp9jLPHYzQg4z55EbCrvx5AD2zGwRXkRC6vhJ4xOIwspOfIN9XWqMG+6QYhkZ/NsCM01bDpxaRDOjXJbSu1ePuZqDdfHCYUHPaAYgbpbgfsLyH71sozQSsC3YgPK6H96V3wpg32BimGGCNdRydfR6rsigv9YNIZK3i5B3hNVVg==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/r0UZ+i; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com; envelope-from=manojkiran.eda@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M/r0UZ+i;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::331; helo=mail-ot1-x331.google.com; envelope-from=manojkiran.eda@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x331.google.com (mail-ot1-x331.google.com [IPv6:2607:f8b0:4864:20::331])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp29w2rj8z2y89
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 01:09:39 +1100 (AEDT)
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-86443cedf93so1455217a34.0
        for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 06:09:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797257378; cv=none;
        d=google.com; s=arc-20260327;
        b=BUhRF46Jmnex9/L8oVhKnCMA2QbcNcUyhjXQR9U4X1qJFEoRTVz52vTny6A1ctgB4O
         8wuOZhOzqqOdnezkBujbU5KAl8dLfB/UGzVvkw9k/WdeZasALy0i0Ix6/SQpLrZEa23u
         PVwX7ZHndDMYXa4Yp0l1negnybORlH+HG1i+dKg5m2cljuUD03UxfCkEoMk56SdfrIfK
         eU8KybyZj3myXBGToFd+yk9YoXJaaFcIJy3mXDVMCW7FMQ5OjTJnjRG7fzEtsUTBU1DJ
         WGP/scPCkwIamCp+pI/L9BAcBTbPlTDa8WsOsOgfTpWFO2/waZCvDVFGNw/i0i3droa5
         yKow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=09SVYn5/AFdUwJunBlCGHp+prax9Q/O7tHSc6pV3kJY=;
        fh=/PDD1hiCU7q+yzGXSOYsOWH59YbmkSLr3m8gQ9IeTsc=;
        b=nSuqzxEJOdIDCAm8L7OYaf8BNjOxvoIr2k/Yd7VKeOpqpNbbGYjwSxDjGJuUejtGmi
         pZFzLRKm2rxwbYxzcegARAUYva0bogcXqUX9Oc3gz8Nj7YRnZbwv5Q7eeteKxroQiMJ/
         lgbFpHrGZlS9NGWlgHDb06ueYGNtbS9T9aOkiC0tqesOwrm3/6rggvIKrYKbumq0tF0k
         zG8i5157jfq1cIPhJ0tCBApy4eEF+x94mepPuenqJ+4sRmK64uRUMgQhXOw0IF9A8iOi
         pjnjVXxZ6A2eIqURFZuFqy4GKzbtFKvjIYTeGbIm4doWSTPqBg60axg38LkEtB2NrqP4
         UfSA==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257378; x=1797862178; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=09SVYn5/AFdUwJunBlCGHp+prax9Q/O7tHSc6pV3kJY=;
        b=M/r0UZ+iZ1qGwvLLv7+XXruLmmCdV95aRyIbvFYBa4aa/Y0Wn7mHLShNx/xGa8vsyF
         LFwJ9YlLRC5DQctdRhI2f8W94cPU1exWqSc5wga3uXfV/ojxdBvNdZfSXTxEknWZCWT2
         TYXyvaVDa/YzvR9OmqLj8N7QkaR7/7Nv88dJbpH9TCmoMuQYPp5ZsSMvWf5UD6w33X9x
         x40B6SCEF3qa5vRp2PCNe3nfcaUX50RmqNieTGcdkqNRXcsKu8B73ZttjoPKHBATGfCG
         XJ1s+Yu4KiPzhhEPE8JPy+5Wcn378s9lvaa+f6Bf9O8wEJcW1veez2ElRNMgV6QwsKb2
         qWqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257378; x=1797862178;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=09SVYn5/AFdUwJunBlCGHp+prax9Q/O7tHSc6pV3kJY=;
        b=wQ6HcvqC+3OhZw/zENr30woIDjL5nQxCbPTDUar7IeO0oQipqpEH57XrH6ZltuFttt
         tExevITVpMMHOKtJo1cTHqxwUti/ubr59uVY9hY0AH4KSd3soUNmw/xvN0bhsIleh+xN
         pxRyuCSd8DapuszK5eowX3+TEblWPQuNBcXPq2Mldwak8Ht/vD0nIPiOtQ/OSQVM0bcK
         jx/Ifj7p0zVPAUsDgBv84UQkTragClDgctB9qOsazzqi93tHJhZN4VmZbHdJiF+dx8Nz
         L64imaL8LqaruRolThz33DOZhebyVuJlHi44+h1RY+T5Mj7lxTfK2Ib+CjF4yLKamtKo
         z7TA==
X-Gm-Message-State: APuU4Z+QbXYNensR/pjbOTbuLje5QCTxuxs05VX2KlGzeF7COxhFQkQH
	N1+9s1/+6lda9JvW6Wf+8s4bl2uiPBKNtIuFtiJVVXMQA4WZ55EBaY1+aZOsttZm+6OrfXxxMA8
	7rOKnFFvU/PgX/ylg6ktE8/Jo+ba9bHCKqw==
X-Gm-Gg: AZFdTZfGmN8YgSmWuVwA8WXoVuu77r6nMpIjCSZmb6YmQMT73bT7rjffg7zXX48iOA1
	X8rkQyJl1HefUV160ZHObq0vYUjH2J8sjfPb21Xilz/6SNcXaWLH2CQcPSzA4PtTW57uQ7c32Sj
	WudPmILbLn7yfbRZ99CWlml45PEG3RmPtY/OVKriqOjY96u8FsX4TJ8m1S6xA0r6MaCD2sTcbbi
	kT+ZsXpkeNr7XqCyP6t8Q1A7VTjQuzjWKx099QdgmVGow+AKCicjB19j0rQTXLiKKbDTomCnBXp
	i4Htx/gxm5VrkVyq8dwBl5s/K2jQQ81LQOn32w1aSHL7VtsOfKQMvfTOo45d+mro88m3tzzr2dK
	jW0N0Vbu0sKDTEDHpMKNVQsEO2UC3ErqwRb2tElkh5ZSu4q+9pzGCM8P0XKufJhlnqU1sbkdhFw
	MCou2GN/9VGTia3EM=
X-Received: by 2002:a05:6830:3113:b0:862:9239:b5f4 with SMTP id
 46e09a7af769-8646f7ba034mr9835900a34.28.1797257377518; Mon, 14 Dec 2026
 06:09:37 -0800 (PST)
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
From: Manojkiran Eda <manojkiran.eda@gmail.com>
Date: Mon, 14 Dec 2026 19:39:24 +0530
X-Gm-Features: Aa3M54oV16EkBdp04t2VFV_JuQkyw_I7fpeU5XQ8pi5e4SXjIEgsaGPQ1PiEASY
Message-ID: <CAFe7vzSWxvcWPZcvT-Q3w+ZTAd0Ca+tvkw17qpS-vY8J+5_NQg@mail.gmail.com>
Subject: Re: TOF elections for 2026H2
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: openbmc <openbmc@lists.ozlabs.org>
Content-Type: multipart/alternative; boundary="0000000000008e967c06629897a4"
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000008e967c06629897a4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I nominate myself for the re-election.


Thanks,
Manoj


On Mon, Dec 14, 2026 at 6:31=E2=80=AFAM Andrew Jeffery <andrew@codeconstruc=
t.com.au>
wrote:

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
>

--0000000000008e967c06629897a4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:monospac=
e,monospace"></div><div class=3D"gmail_default" style=3D"font-family:monosp=
ace,monospace">I nominate myself for the re-election.</div><div class=3D"gm=
ail_default" style=3D"font-family:monospace,monospace"><br></div><div class=
=3D"gmail_default" style=3D"font-family:monospace,monospace"><br></div><div=
 class=3D"gmail_default" style=3D"font-family:monospace,monospace">Thanks,<=
/div><div class=3D"gmail_default" style=3D"font-family:monospace,monospace"=
>Manoj</div><div class=3D"gmail_default" style=3D"font-family:monospace,mon=
ospace"><br></div></div><br><div class=3D"gmail_quote gmail_quote_container=
"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 14, 2026 at 6:31=E2=80=
=AFAM Andrew Jeffery &lt;<a href=3D"mailto:andrew@codeconstruct.com.au">and=
rew@codeconstruct.com.au</a>&gt; wrote:<br></div><blockquote class=3D"gmail=
_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204=
,204);padding-left:1ex">Hello,<br>
<br>
I&#39;m announcing the beginning of proceedings for a delayed TOF election<=
br>
for 2026H2. Deliberations on the lapsed election can be found in the<br>
following TOF issue:<br>
<br>
<a href=3D"https://github.com/openbmc/technical-oversight-forum/issues/69" =
rel=3D"noreferrer" target=3D"_blank">https://github.com/openbmc/technical-o=
versight-forum/issues/69</a><br>
<br>
Members elected under this arrangement will sit for a shortened term to<br>
minimise future deviation from documented election processes.<br>
<br>
The roll-call for 2026H2 is available at:<br>
<br>
<a href=3D"https://github.com/openbmc/tof-election/tree/main/2026H2/rollcal=
l.json" rel=3D"noreferrer" target=3D"_blank">https://github.com/openbmc/tof=
-election/tree/main/2026H2/rollcall.json</a><br>
<br>
Three seats are up for election. Currently those are held by:<br>
<br>
- Andrew Geissler<br>
- Ed Tanous<br>
-=C2=A0Manojkiran Eda<br>
<br>
All 3 are eligible for re-nomination / re-election.<br>
<br>
Nominations for those 3 seats may be sent to the mailing list by<br>
replying to this email. Only those eligible to vote may nominate or be<br>
nominated.<br>
<br>
Nominations are due by Thursday Dec 31, 2026. The election, if<br>
required, will be held for an extended voting period from Friday Jan 1<br>
2027 through to Friday Jan 29 2027 inclusive. Details will follow as<br>
required.<br>
<br>
As usual, disagreements with the rollcall results can be raised to the<br>
TOF.<br>
<br>
Andrew<br>
<br>
</blockquote></div>

--0000000000008e967c06629897a4--

