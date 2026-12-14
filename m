Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87F9B606A32C
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 14:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPfNbXrW
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp2m05FQ4z308j;
	Tue, 15 Dec 2026 01:35:44 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::333" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797258944;
	cv=pass; b=EtSYHrZvKQD0ax+/hKFp3E4bZDBG2f7zPpU9LY4Rw86uDaP1go0NQuwGdI4y6W2ymEJ8X+NYUP+s2PT/AMPLxnfJeurYGtBiO9u+DXhIiExXLujWFNlOKVCSM0+DyGmrvV0RBt56NqRP/wIOEt7P8LzAqblqqqJeekLRKKgGAlj5AI/Mt+/hQ+mWqm5DZMVC08tac9RbRyUaf0V+clvxshWgXENyCKx4in0tDPz+GzzVxsd4yF9UCsMpyUqeMhLurmYeTIPG1YvjAMTus7Esuw098wizzrh+81JdgZwNDO3TEYfmKBwUyYoAVlLC9WdFLN9+32442PPWiaM0hTqHqA==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797258944; c=relaxed/relaxed;
	bh=vm/hvjCwXz3IB4bMi62ujhOopNYvebq9N/Vwt9dPrgc=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=ArU2RsEwYGdgwMDM6jkiqnUGWZs8WWvUTn5Vzfp+6buiipviAWgHDKo9wYRj+BvrvIkGes8JsI4sdrTjNtlGN23nP3hji+HFWiv+uQS6177V8JKhgH0erip/T+yOja0CiHQ/fe55yFXH5Qx1AABYkj8q+Ajt5UYig1FMr6FFdj1NlsHyswIKb6YaLogHni4GXdnOL/CyIEV5CgQTK7TlwXWuNXahE0x4X81IE1Tno+sJYhMreRWxNtt35x4H2u9enNKIlxEaoPhSbhRETW8ebOLmUUQ3elo1QPSPCCdTdksEfwS1wB/IIN0hmb1S0VMjv51hhHB10zWcXtINqGVDhQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPfNbXrW; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com; envelope-from=raviteja28031990@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WPfNbXrW;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::333; helo=mail-ot1-x333.google.com; envelope-from=raviteja28031990@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ot1-x333.google.com (mail-ot1-x333.google.com [IPv6:2607:f8b0:4864:20::333])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp2lz0ByRz2y0B
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 01:35:42 +1100 (AEDT)
Received: by mail-ot1-x333.google.com with SMTP id 46e09a7af769-862b090e41eso1705134a34.0
        for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 06:35:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797258940; cv=none;
        d=google.com; s=arc-20260327;
        b=LKUvh7Yu3F9Tcfh0CZMOLGPwznl2Q00TNuPKqvTRzTQrId4K3N4mfvSNSa0kdwxdKy
         YHxDRwhge4iUecfYx6Jdmpg612QDR7Gp5GbQvE+/GE7Up+6qFUFHKYJ+dZEy6Lu6AMig
         D0yTY75Xcds+8AFwpzr1f2Pdmi43fTMwuYyhe+PdQJtixhKQus53f4X76R8/4jfjSZY0
         aDcIyZXcM8xo8bqJNnFrBL8S7HADvlA+yMi+gSYOHDrkw98LGmE8FCmolc83B/r/EH6a
         C4Yq//3KHuECn+FK1q0BWY523yQtQA9h7eA6m69gLrbIH23p0WaMj0A+nALQeJgJ24NB
         GvSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=vm/hvjCwXz3IB4bMi62ujhOopNYvebq9N/Vwt9dPrgc=;
        fh=/PDD1hiCU7q+yzGXSOYsOWH59YbmkSLr3m8gQ9IeTsc=;
        b=cg72Nwst62DfI/TSNUNoyTurgJ+i0b8md/hnk4M9yokFoCVxivhHE6tmHv0Gc2lFyR
         lWZfJPRnfmG5gYN9S/5lFRCTPHdlS68Nvq+YBmTLnwczIvTrKPrWmoVe7Y6fYN9bjO0o
         9J7v7c+x9dueG7iTWupAwPy0iIL8xxuIqUwn34VzEl6hl2YAL9ywvv+35IZNAkJz4xYq
         7LymK3hbH9aGS5h43y51oUHJU3F+SWF9JDBOyzUAIGajpjLp0J/eaH+ttn7aasPzb79G
         F6+KFEjAJoNEZaAX1dkm+rbN7Ym4MSsk/vgaAVg3YlKyDwKsRCAjbqLxDvVcVaHvBgE8
         kd9g==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258940; x=1797863740; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vm/hvjCwXz3IB4bMi62ujhOopNYvebq9N/Vwt9dPrgc=;
        b=WPfNbXrWLgtN6kJ5Tsa5/I9glplAUpBCIXw/i7ShUHaLk3JkW9+SfYbyxj2Ihiwwx3
         dW0H+SitFqNDFih5QWEpFdUtOLO8uMVqC2X3mUzLj1nKhH5IoxnvtDeymKtTGicdXa6l
         Lws4A6q82+rBfYuv8wFpGmQdoG0gTVImnc7Pl3Xz9KS+Nbqa+PuqcR6IQZAX1lsZh1Pd
         b68Cwdt6TVN5SsgwzYdqcbEeSyqz3jGbM0x0E64pSdwISll8dCDm6DKe6153Gmv4ILxj
         IJQApaBEvbJ12TtxGezRGxg2wTqrZ4Pmaj8lmByANCICxWpekqRlCdJz8K/+/gvyOoU3
         Ig2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258940; x=1797863740;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vm/hvjCwXz3IB4bMi62ujhOopNYvebq9N/Vwt9dPrgc=;
        b=nmi9DOh+pP83qn3MBSjIh0rJaZjHERYwXsU+pHDXdGLy/7e3h6iZ5/IOlLnE7js/Io
         Giq2k22t8vQuljYn4SLFWC/KdQh60aKpNmUyVwK1RZ/y+lSUIaMHZUOMW8IItWjHw/Li
         lpIZGKIQIg0PvAXe/iI/NLj9BOkWUih9OEWWpZKbJrtB5zxEPTmdD3Yc4SJabUP/wUB2
         tG6/GlPtEXFwxbWwngZdCChLRqZCxgDk6oIBpdwGe0UdVAWawDnEcXe66S7KKOvppWC8
         pJogeArkjwoGHGDcInq01UmUFo3CSMUEUAUXSSVSTY2YR1IvLpEngS41p1wh9NMESKHp
         pSQQ==
X-Gm-Message-State: APuU4Z+rAc+yLLKcDKgkJSlFyKM/Em44+x9SkET+G9Ak6fP6FVu8aIXt
	15MQz3bhVLT8H8iYkDKautGUEZe0DSyADReCBirtsOBExacJvClLXPt1VwP/Sznesjgl1gONPvW
	MULhVHacb/GKe84Kp8Pnt0XiItH8Km+n+k1TM
X-Gm-Gg: AZFdTZcecZCZfI/y0RfQZWQw3/ZnsmgIZNCpyt6A9jbngk1YFdws4F4b9Ddi6pJiqXH
	YXia1oP2eZnIIOJoM/Q/PHP43XA4n7dHJjjd4oW4HCj6J3Qwlco4oVmKyL1Y2U5ArLuacONm/yy
	C2aYbDE3lz81VfMU9jlb1S4RtuK9/GwGjbDl+o9abawRp01oYV8+Gbm6rVVYRRy+Jm/nqpQXdcG
	L3IVePIpnfOVQjNv6RhyG8Hy7SXtEKPKTf6ZYncfXghqKaeetCchpA8ohv4t23WjpPdJEdpcAiV
	dm8LkAennQUTi60mMOUK/HoPpH6bi/twKYaU1sCRiZQ8GoLZ1UO8XDLBsOaA4Z+dhFM+A72pulQ
	mhAZ2+9lVmz9sfSwqExkmxu4uefW34Qm+oVhB6tE4ht53oyWHrwdIVJMaQJJv
X-Received: by 2002:a05:6820:151f:b0:71c:21c6:4047 with SMTP id
 006d021491bc7-71c5fb51746mr7062991eaf.29.1797258940268; Mon, 14 Dec 2026
 06:35:40 -0800 (PST)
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
From: raviteja bailapudi <raviteja28031990@gmail.com>
Date: Mon, 14 Dec 2026 20:05:28 +0530
X-Gm-Features: Aa3M54qKclivUYtkY5JMRiSq1qjdTVR-H03cSztM7qr3dberz21FUk77SCjEn7Y
Message-ID: <CAM4DKZkUy6Uz0udbuwXuURhN64oAz5CQKrOF3O8WB5ca23MSiA@mail.gmail.com>
Subject: Re: TOF elections for 2026H2
To: Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: openbmc <openbmc@lists.ozlabs.org>
Content-Type: multipart/alternative; boundary="000000000000b442e8066298f4b0"
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000b442e8066298f4b0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

I nominate myself

Thanks,
Raviteja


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

--000000000000b442e8066298f4b0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,=C2=A0<br><br>I nominate myself=C2=A0<br><br>Thanks,=C2=
=A0<br>Raviteja<br><br></div><br><div class=3D"gmail_quote gmail_quote_cont=
ainer"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 14, 2026 at 6:31=
=E2=80=AFAM Andrew Jeffery &lt;<a href=3D"mailto:andrew@codeconstruct.com.a=
u">andrew@codeconstruct.com.au</a>&gt; wrote:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(2=
04,204,204);padding-left:1ex">Hello,<br>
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

--000000000000b442e8066298f4b0--

