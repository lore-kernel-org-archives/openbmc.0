Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85982606A31A
	for <openbmc@archiver.kernel.org>; Mon, 30 Nov 2026 21:52:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4LyFoM+
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdd5w3VVPz2xRm;
	Tue, 01 Dec 2026 08:52:04 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::e2b" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796075524;
	cv=pass; b=aEcpsfdWpF2TeXtHq42hEsik3XJF4fIsMTPF1mJAcQ2nAZQy5/2DOkJgfjOvp3VLCQ7yuV6VnRs9XPE4cpRQQ5HjhKyjgpj6yHJEMhqys9bCRZsydH//0w43PrmhgbLlgajX9gPyTRJ5uQ6Ax/ECiS4c5fL977uNBMPEhRHexE38ui4ntRSvMh0loJtGexs4z7OmejfDi/vTvz6ERZKzwavpQs6Knqialvawti46LxveZkO0YlBOXIB/NwKIp0gFaTAGk4qLXbtMT1u9Nl3asPYk7yyzfjhIe85LSXKLUSq41OeJoLYnGM2hdY/OXoHgj11cz7cffX3JKFk6l7S0Rg==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796075524; c=relaxed/relaxed;
	bh=Z2LvPDmPFmTP6RdmX9fOKXJS6u4/Tp1/Y0Pq7RbEi3c=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=iFZFztjsckkv7qdckCxo8+cSL11PMxtTy6dtl53A1m+1kYdhHGgA32H1e8jLlP6sMUS4wxfDWC+oybl9Ohr40TF7gZt4x3r9qFhLrEhrTzb3wrYEz5Q06povyfosN4lKcRu4bFrv6Fz/fAziQDHYEala9ZVBLvHsegNInYs432DMEn1dn2WwoZt51EnEGksCVUoo8Pe1Vd1se1La0jwnI++tXvZQ5CldwSEV6XsxVI3nZ1TC7aBsr6tjANX6gtcyqBETrnOibSyABdMvs+gUr7klDMwxow5zw2VjYgAN3uKQD9WrrkjRhqPmqv5I1M6XzfBrb/wGFZYDcyeKMlmjGA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4LyFoM+; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::e2b; helo=mail-vs1-xe2b.google.com; envelope-from=geissonator@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J4LyFoM+;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::e2b; helo=mail-vs1-xe2b.google.com; envelope-from=geissonator@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-vs1-xe2b.google.com (mail-vs1-xe2b.google.com [IPv6:2607:f8b0:4864:20::e2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdd5t4ZBLz2xMt
	for <openbmc@lists.ozlabs.org>; Tue, 01 Dec 2026 08:52:01 +1100 (AEDT)
Received: by mail-vs1-xe2b.google.com with SMTP id ada2fe7eead31-7d2da166818so6616042137.0
        for <openbmc@lists.ozlabs.org>; Mon, 30 Nov 2026 13:52:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796075519; cv=none;
        d=google.com; s=arc-20260327;
        b=I8le0MB8C+syHKyaVfVEaRNSRrwobDU+LbOm8GWyp9vQ2xyd0N8glE+Ssb2VRHXyB+
         VJSqiT5Ru0hE3afxvlXRQj8nhL6tLD/EOTrTlQRaq1ziqWo4sj0ON0/iYr49ZrI1pa1R
         NHKP+PVOkFaAJg0HI1XLN9OAAd0bmvCdrz6o4QHDLLtKRQHqXFDeP2kKUyd5agWAMKmz
         o7gYnR5EKxlV5JU69LrDDHqqV/YCqP6nTkvWAPntXmdB0E7ZkrWrj4j40xLdYYqf7u/C
         14yb0WYVCPbSZbagKB5HVhSlRBFmmpYBtyAG0JCOjAorbnq/uXzq1G1YRZTI8dzmjGbe
         Q1Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z2LvPDmPFmTP6RdmX9fOKXJS6u4/Tp1/Y0Pq7RbEi3c=;
        fh=AulSu6x/5SDhPgZkRV6pJvnrS0BQy2Exe9ZZEP6iE5c=;
        b=btgznrr2mUFnbunNFfMYcCIxREo2CV2cqd/TapubQ3gkAGuMC8a/SKFrJ5zA089Jcl
         1d6G3YIqGHMFSqHzvs0+S0LdYq4Pr3loJVeULHIrKGYHdLKyjl4oUO2Ujte+vhvS6fTr
         gE+9twyJGwALSrd8qZumh+sI2J8YPiAUNKQoKuBM/pDw4loxx32pjvbUX/vlTFmCve8v
         1cYv4QHp+2JH+8wmrCKVkcutytys425IlqH+AurlIjVFgHLEAZ3aWzyQIIJm6xjDkc1N
         37kk4nGrAR1PkfNg0iIwyKuFwAhVx4mqyqTXxGD4spq/CS6gcQ6ANj/dKBkqRwM93Sp9
         16gw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796075519; x=1796680319; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z2LvPDmPFmTP6RdmX9fOKXJS6u4/Tp1/Y0Pq7RbEi3c=;
        b=J4LyFoM+6FNpYEu7aMxzQUbAuCUk3MeMcO//MBhhk/oUvqeJ6qJMpyjAI0RwOoCCb5
         TyOA8OHbAJZori2ZJFX0ZwmYIXP6d0AWGsvLTyN9ouL6xmnGK+Zjt2XoRkXS98Qas6ok
         aZEGiDQsnClRz4VGp7imSeVLzhWaPzC/ToxkclkvsBjDZpf/YYOk5H1chTffmJFGZCLW
         JOkRsJ20UH9xGecAYTdfnZQFmxeldu8mb1XfDorYyW5vYdKoS0BaAyOPedvtl9Kp7oqW
         xpt1rwOBCA77T3SO90IaS2tJncvL7PKSYFi5Ygmz4ymsb36RP2bydUnSgJ0umxw+bcMQ
         0CPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796075519; x=1796680319;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z2LvPDmPFmTP6RdmX9fOKXJS6u4/Tp1/Y0Pq7RbEi3c=;
        b=IcXc3vRCua59V0JprLMFNtvzjh/gigIdQ0gbDq1n3I9wNzkpOAQtnAFu+okjXTUrNz
         NELhrd+vcIV4E5XkU3z4hWHkbLgx/G3UM9RWJSSqq/Xdmw8CsJtXr211D9cO8V2loa9N
         VBMTBEKs/jk9aak094+TZR9dJO/GhHMLv7vYJ6fWQ0XtLinQ3XnAQ0nG1x+y/0lzEkO0
         hsjzrxC1t9Vf8twj9HcJFn6Zc/Hn+nfwotPJwcadi4gwMYbOVv7EuVDS2+W5pAPvWVkI
         yOiRzHjyiFNGLl/nWvvRsBEccvMWaEI2dYbUQOkHOLjxNXGrI4MGL5OM6fccoE8s2guc
         DYgg==
X-Gm-Message-State: APuU4Z8qwgF/MKCrXwpbV+Yr6IZ5zU1G3Pqr/dCpTaARNgZOqBZZs12c
	dFREHwNtcKdg62wKHKrp1776AIsKI/wcYkf2+Xb85TVwSpAUnP9krzb1Lixa7FCEEDGwRUomyWQ
	GfYDhrkgERL2Qo5JVo1IihNFPMT2ShsdcbZlo
X-Gm-Gg: AZFdTZdPUbU8T+LIby6L4OQuRfHLVQW3WdAqstEVMOnz/0Sk5FTdgxJbJr+1xjBWfuw
	M9m4OuPt4bWnw3ltSBYR5bTgOMX7RtXAVNe5qhHv46tM2ZMKGijamAaSZYYhtZdlb/gT9eKVcm1
	Rs7/YGy9xxzBqUJFGQSMWzelWOysTejcXS1SO7gkmioiWqs9Nhha9OH60u2xDns28oZASy4wItg
	eZpMzkuxavayUJGK47thhmfVjQTLIuWYALmtU4FggrROgZ+gyK+DsOjEkoIBlAxhJhhbvT1r/7m
	PG9byO+vRyxTDAmOydrv/SpNjiay6iDbg3JpYZ9QrrLlFIuckJt1jr8KXukqO4e8nYTivH5l2t/
	qnpCTTYC8Ry00GTtu+5NAGa5WiLl6H7Zy0B8k1N0K484ycI7jQb65F0n1KKZmasEU1/cF9J44HC
	BZG1+nr1x/Vxs6VBs3LdhzdQ==
X-Received: by 2002:a05:6102:6f07:b0:7c3:881f:b775 with SMTP id
 ada2fe7eead31-7d7395e3242mr18700308137.24.1796075518897; Mon, 30 Nov 2026
 13:51:58 -0800 (PST)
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
References: <CAA=gzfAPQoKAamR6Rcy-W+MYO=T-VLcAdTXvyz2kBo+1SJE-Tg@mail.gmail.com>
In-Reply-To: <CAA=gzfAPQoKAamR6Rcy-W+MYO=T-VLcAdTXvyz2kBo+1SJE-Tg@mail.gmail.com>
From: Andrew Geissler <geissonator@gmail.com>
Date: Mon, 30 Nov 2026 15:51:42 -0600
X-Gm-Features: Aa3M54qAL5yda6XIzqTaEvoTd-Zjbr5wvarxGU4wdXXLmfz5fRqVtPgaxv_oDSQ
Message-ID: <CALLMt=rnJtPJnbLWa9zme3cXmiKv6cy79vsM30=v+h33OYgG1A@mail.gmail.com>
Subject: Re: CLA approval request for Gerrit account adi0x90
To: Aditya Gupta <adi0x90@gmail.com>
Cc: openbmc@lists.ozlabs.org
Content-Type: multipart/alternative; boundary="0000000000004b329b0661856b1b"
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000004b329b0661856b1b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 5:25=E2=80=AFPM Aditya Gupta <adi0x90@gmail.com> wr=
ote:

> Hello,
>
> I submitted a signed OpenBMC Individual CLA to manager@lfprojects.org on
> 30 Oct with additional follow ups.
>
> Could a maintainer help get it on file and approve my Gerrit account
> (adi0x90, adi0x90@gmail.com) for CI?
>

 Hi Aditya,

Please read over
https://github.com/openbmc/docs/blob/master/CONTRIBUTING.md#starting-out.
The high level summary is that due to a variety of issues we are being very
strict on accepting ICLA's. If you feel you still qualify after reading
this, please provide some background on yourself and your current job. I
will need mechanisms to verify you are who you say you are (i.e. something
that ties your email to a public account).



You can respond just to me if you would like to keep it private. I'll also
need your ICLA.

Andrew

--0000000000004b329b0661856b1b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29,=
 2026 at 5:25=E2=80=AFPM Aditya Gupta &lt;<a href=3D"mailto:adi0x90@gmail.c=
om">adi0x90@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,20=
4);padding-left:1ex"><div dir=3D"ltr"><div style=3D"font-family:arial,helve=
tica,sans-serif">Hello,<br><br>I submitted a signed OpenBMC Individual CLA =
to <a href=3D"mailto:manager@lfprojects.org" target=3D"_blank">manager@lfpr=
ojects.org</a> on 30 Oct with additional follow ups.=C2=A0</div><div style=
=3D"font-family:arial,helvetica,sans-serif"><br></div><div style=3D"font-fa=
mily:arial,helvetica,sans-serif">Could a maintainer help get it on file and=
 approve my Gerrit account (adi0x90, <a href=3D"mailto:adi0x90@gmail.com" t=
arget=3D"_blank">adi0x90@gmail.com</a>) for CI?=C2=A0</div></div></blockquo=
te><div><br></div><div>=C2=A0Hi Aditya,</div><div><br></div><div>











<p style=3D"margin:0in;font-family:Calibri;font-size:11pt">










</p><p style=3D"margin:0in;font-family:Calibri;font-size:11pt">Please
read over <a href=3D"https://github.com/openbmc/docs/blob/master/CONTRIBUTI=
NG.md#starting-out">https://github.com/openbmc/docs/blob/master/CONTRIBUTIN=
G.md#starting-out</a>.
The high level summary is that due to a variety of issues we are being very
strict on accepting ICLA&#39;s. If you feel you still qualify after reading=
 this,
please provide some background on yourself and your current job. I will nee=
d
mechanisms to verify you are who you say you are (i.e. something that ties =
your
email to a public account).</p>




<p style=3D"margin:0in;font-family:Calibri;font-size:11pt">=C2=A0</p>

<p style=3D"margin:0in;font-family:Calibri;font-size:11pt">You can respond =
just
to me if you would like to keep it private. I&#39;ll also need your ICLA.</=
p><br></div><div>Andrew</div><div>=C2=A0</div></div></div>

--0000000000004b329b0661856b1b--

