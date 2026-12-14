Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3E95606A31D
	for <openbmc@archiver.kernel.org>; Mon, 14 Dec 2026 15:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4b+oZAG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jp4LQ0kwjz2ygn;
	Tue, 15 Dec 2026 02:47:10 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2607:f8b0:4864:20::a2b" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797263229;
	cv=pass; b=HZMauKENYvNb9ly3BWX7U9VnY738tyw5PmoHY4AP6sv9QR4yv4lHmWfsD6LQO66q6eXVD45ZyPWAo2WLZ7V3YtR1IRND/8ErG9zqiml35lo3UAg8Ghh/eDGm+mqpatbTbf9bg/NZOAZ1MVZFsX3VsVFLarfrK6IYe36rutVFt8iPQIGikCszryw0TixQTivN3enNffgTsMQ30UNaaFFLKf29OPwZsnUaCnzIv1TxvrTZPh+3RO01GsZUGKebSSKGWMBWP9Duh/mWDk8lnfd6s7irBC8TxCYN8SY5z3ZldJKrHrH7ciIUhcTU+Rk0gfwqy2oF8+ZYVupY2FzmVkMx8w==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797263229; c=relaxed/relaxed;
	bh=DcwDTztE3D2l9Zm2jjFcFyFCSQMrtd8yow8/hOB8ZXY=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type; b=cowz2nhCtMe4uuzKDnPEqEXCibnqyjax66uP+R5hHUzyEmQ791QawReF6EJeW1hBcu0I1NAVXggeVYnrZur6egEVUXbfLJLbUNGpWcMpKtCL7So3GbmCSDGkky0leK3wchNKqrDFiQRDdJYiySaCwcLNPAQJov5zml9nbR4OBN8OuAYMli2GskitrXlVIKFFJTiOSzE4w5ywO4mP9A92wrI79JpdjR8mFiCki/UGMz38FTDLPAUjeCad/eIlQ6nBkKuoOzQyQZalxUXAB1QVr724BzX8jzTSzr3PJtBLXx/PvPovmZkZXPnqpqYRNE4ziP3u6geXWzn+goEsDam5LA==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4b+oZAG; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::a2b; helo=mail-vk1-xa2b.google.com; envelope-from=geissonator@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4b+oZAG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2607:f8b0:4864:20::a2b; helo=mail-vk1-xa2b.google.com; envelope-from=geissonator@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-vk1-xa2b.google.com (mail-vk1-xa2b.google.com [IPv6:2607:f8b0:4864:20::a2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jp4LN2MR4z2xNT
	for <openbmc@lists.ozlabs.org>; Tue, 15 Dec 2026 02:47:07 +1100 (AEDT)
Received: by mail-vk1-xa2b.google.com with SMTP id 71dfb90a1353d-5f046d57d99so1090140e0c.0
        for <openbmc@lists.ozlabs.org>; Mon, 14 Dec 2026 07:47:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797263225; cv=none;
        d=google.com; s=arc-20260327;
        b=OrwjJ//9GIzdhUWNB06M1bnBrZNH3xF1ly6lMa6vDvbVW+CyvSh1krv8+e2kRfw/ES
         1GcXRqVQBi0vTvq0OD3vZQkak4qkMrIb9tvWMTeQJDx+jmldB1aTN3R/z2uWHJqQCXNw
         hj4NymvMLrkqM3SfqQvJWJBnVuA9P0CCL6sdBzro1ux9rDSmo2bwCv8AFkZ5k266i5CG
         xsbm0gBBo+uqTAoedUfvcw8obns2/uItO++Bpiett1LBJXxiBQYWdCJSXaln0TjMhDIT
         GQSlS2VZRgZzs0pTyorGY6pW6eZytjJxb4q8zKSmLOc1GRMr4rrcvaNIB3JwXV/CN6Kv
         ILoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DcwDTztE3D2l9Zm2jjFcFyFCSQMrtd8yow8/hOB8ZXY=;
        fh=fcIlr4I48HsT3rrY4uzVtjncbQNT6slOAwUx5HJA6Qs=;
        b=DlGW56BfZo4zH8SyZrGcKTYZV4oLT4fFB8uM7RFzR5YiQGGwqUXcDJcqn/gN8sNI1V
         LxQGPLVewUGtoYSXnR3Kishv7Unz+rXz9vELLVqECb2+0l8IwpZ75AL/yjo9+rQvtX92
         zKflVJsysIZg4QoDjNsvJPTBn02oxzF8rZQc/X7Z1N0B/LyXLs1U+7NMuUs1NKdnWbs8
         Dic4ALmQC4AR/0Qb5cErQel/8Wf+7d8oalqcR8rWHGopNgVa3NYC2dxnqeniZPQK0qfF
         jYFh9Tr12hoUZwxnIE9RRKUjrVvgzGn8TM7j/KRHwRmOl1HjVYt1sQ3i/xXnNGTLuUaS
         hJcw==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263225; x=1797868025; darn=lists.ozlabs.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DcwDTztE3D2l9Zm2jjFcFyFCSQMrtd8yow8/hOB8ZXY=;
        b=L4b+oZAGIo3CveevH4hYG+05D0dzeRl/XeW2HlYS0KXCmwQSAZDQe8lLHLlK24WJIr
         1l7rbsouUYNQ2e6iWGBu1eNWlsAbTHQdMjBstTpUOmopomPyf0z4e/ihSe+upW2x1Z/4
         NebTbYvicb905b8o4BlR57zhs82rjSS9g3zNwM5R4uQZDN8m0SX5sMZQFXTSjnsWCUGW
         OtVx72eZaMcvJfI5I5o4qG5GLW/zEDMfD1OVtb5na87NGdacdpU8kuCNzWgmw3GYawWI
         agVm8g6CG1faLuJAKIqrSOC2RYiXIcyFdMrWR/pZJYUB3ONcc2i7QY2HdRz1Zk+Ca/dd
         zKmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263225; x=1797868025;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DcwDTztE3D2l9Zm2jjFcFyFCSQMrtd8yow8/hOB8ZXY=;
        b=cs/4aOtECTZaY4d/7recBi6jmbDzRF3KZs4wyiXQfOohxkg+c/sllSeMoqlccmUBHj
         MgBjIEsUtW0SWR50Q5OsHvEAJKQzbXqOUPC8/eqj9B22dfTNHbYDuPmdBQw3G1qA2Tu8
         If2k202Szv3LeuPUq4gQGTaGYm4JhALKrSklymsnerp9ysGBpsINtMVzaVScl4oKrXy0
         44phOnZxEihrFyO9Aru8kV6vz8vzJxrlcHXs1XoGgCaEY37vCCwr7CYxvXzl+s9BBJYK
         PezHNUDtTT30uV8J7KcFC0A3v88c43A66fG+o0/yYSeKQLv1IPVsX6mRJCZXaUQr1DHU
         R+sw==
X-Gm-Message-State: AB4q+uE3cA5Bk2WlPiUZDX3zOaNCWF5LnAGX/snNPbzTIHbzGn2kWbnF
	rQ9Z2YeR8CtbntRaM4suXDoLaqStb3vAGZ6QvY66Z1hXVaUJnr99QkFtASY3cUJgPshQe4wveFt
	swyE1FHjb0+x/hAk92dQY1TTzuEM3gBE=
X-Gm-Gg: AZFdTZc3ADzBCiEU2ujTVpW28BnxQUU8UbyVJj7fx5Ug1cHWDuxR87SCAL/lUVIZm0e
	DSdObNE+a64MPoyOXQSa37PFR/MCLC6ki0G0IQHlIjXPI01V6qHy0ggxYYwu0YV5XoqfUKl1nPl
	sp2lAW1Vocw5GIH/cOWMUp51+bxhW86sAAhVEGsi2smd7h7BOMoKM1WCCLy9TzoBf8Hrwxip5U7
	N6rdMar9CwA47w2yKeNuCVHj6qzcx4jXpLX9bOjeke/GTOXWOy9kv6OKgH3Q2V0EkTwQOOALKJo
	9gJVqyAX/4UM8ddXOrQDTCZcX3skbB6zNPc9TXcLOkyc9VkGuJWBomWHSx5qW6SAhgxd6ZJpuAY
	Sv5hFylaL8VFWR+toXcPDrH4Tf5ZGcI0+pCHsnkOi6avf0PtuGJJmPRS7LNoe4dsNRfX9U3IpqB
	TubXulgVYaNmrc4L/Iuy28CWRTMGLip5p9PhC+jGsS52M=
X-Received: by 2002:a05:6122:c8f:b0:5f0:3a4c:dc1f with SMTP id
 71dfb90a1353d-5f17eaaabfemr3343338e0c.17.1797263224895; Mon, 14 Dec 2026
 07:47:04 -0800 (PST)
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
References: <CAE-y6GOHYPUtigVjZMyTPsQGafwPLrh6Q25L6_DZLx7Cz-PVeA@mail.gmail.com>
In-Reply-To: <CAE-y6GOHYPUtigVjZMyTPsQGafwPLrh6Q25L6_DZLx7Cz-PVeA@mail.gmail.com>
From: Andrew Geissler <geissonator@gmail.com>
Date: Mon, 14 Dec 2026 09:46:48 -0600
X-Gm-Features: Aa3M54o21UzQlBWBFcQTppLVBRUpts620wSfWjRCfln0pS8X03axU2RscqdkjDU
Message-ID: <CALLMt=rpRqvM24-a9jMGW8zYBTGZnXXfFJG615JO5o=eG82uEw@mail.gmail.com>
Subject: Re: ICLA submission - Chen bosheng
To: Dd Chen <cdd72981@gmail.com>
Cc: openbmc@lists.ozlabs.org
Content-Type: multipart/alternative; boundary="0000000000001680e4066299f4f2"
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000001680e4066299f4f2
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:03=E2=80=AFPM Dd Chen <cdd72981@gmail.com> wrote:

> Hi Andrew and all,
>
> I'm submitting my signed OpenBMC ICLA (attached). I sent it to
> manager@lfprojects.org on 2026-11-24 and followed up on 2026-12-04,
> but haven't received a reply.
>
> I'm contributing as an individual. I'm a graduate student and I'm
> not employed by, or contributing on behalf of, any company.
>
> Gerrit username: bronson0413
> Email: cdd72981@gmail.com
> Pending change:
> https://gerrit.openbmc.org/c/openbmc/phosphor-bmc-code-mgmt/+/97783
> (CI: "User not approved, see admin, no CI")
>
> Could my ICLA be added and my account approved for CI?
>

Hi Chen, thanks for your interest in the OpenBMC project.


Because ICLAs give contributors a long-term trust relationship with the
project, I look at each one before approving it, and your first change
being in a security-sensitive areas like firmware image signing makes
review even more important.

A few things I'd like:


- Could you provide something that connects your Gerrit account to your
public identity. Writing from a university email, or adding your university
email to your GitHub profile, would be enough. If you can't do either, tell
me and we'll see if we can find another way.

- A short note on how you came to OpenBMC and why you started with image
verification. Is it for a course or a research project?


Feel free to reply to me privately if you'd like.

Andrew


> Thanks,
> Chen bosheng
>

--0000000000001680e4066299f4f2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 10,=
 2026 at 5:03=E2=80=AFPM Dd Chen &lt;<a href=3D"mailto:cdd72981@gmail.com">=
cdd72981@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex"><div dir=3D"ltr">Hi Andrew and all,<br><br>I&#39;m submit=
ting my signed OpenBMC ICLA (attached). I sent it to<br><a href=3D"mailto:m=
anager@lfprojects.org" target=3D"_blank">manager@lfprojects.org</a> on 2026=
-11-24 and followed up on 2026-12-04,<br>but haven&#39;t received a reply.<=
br><br>I&#39;m contributing as an individual. I&#39;m a graduate student an=
d I&#39;m<br>not employed by, or contributing on behalf of, any company.<br=
><br>Gerrit username: bronson0413<br>Email: <a href=3D"mailto:cdd72981@gmai=
l.com" target=3D"_blank">cdd72981@gmail.com</a><br>Pending change: <a href=
=3D"https://gerrit.openbmc.org/c/openbmc/phosphor-bmc-code-mgmt/+/97783" ta=
rget=3D"_blank">https://gerrit.openbmc.org/c/openbmc/phosphor-bmc-code-mgmt=
/+/97783</a><br>(CI: &quot;User not approved, see admin, no CI&quot;)<br><b=
r>Could my ICLA be added and my account approved for CI?=C2=A0<br></div></b=
lockquote><div><br></div><div>Hi Chen, thanks for your interest in the Open=
BMC project.=C2=A0</div><div>=C2=A0</div><div>










<p style=3D"margin:0in;font-family:Calibri;font-size:11pt">










</p><p style=3D"margin:0in;font-family:Calibri;font-size:11pt">Because
ICLAs give contributors a long-term trust relationship with the project, I =
look
at each one before approving it, and your first change being in a security-=
sensitive
areas like firmware image signing makes review even more important.<br><br>=
</p><p style=3D"margin:0in;font-family:Calibri;font-size:11pt">A few things=
 I&#39;d like:</p>











<p style=3D"margin:0in;font-family:Calibri;font-size:11pt"><br></p><p style=
=3D"margin:0in;font-family:Calibri;font-size:11pt">- Could you provide some=
thing that
connects your Gerrit account to your public identity. Writing from a univer=
sity
email, or adding your university email to your GitHub profile, would be eno=
ugh. If
you can&#39;t do either, tell me and we&#39;ll see if we can find another w=
ay.</p>

<p style=3D"margin:0in;font-family:Calibri;font-size:11pt">- A short note o=
n how
you came to OpenBMC and why you started with image verification. Is it for =
a
course or a research project?</p><p style=3D"margin:0in;font-family:Calibri=
;font-size:11pt"><br></p>

<p style=3D"margin:0in;font-family:Calibri;font-size:11pt">Feel free to rep=
ly
to me privately if you&#39;d like.</p>





</div><div><br></div><div>Andrew</div><div><br></div><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex"><div dir=3D"ltr"><br>Thanks,<br>Chen bosheng</d=
iv>
</blockquote></div></div>

--0000000000001680e4066299f4f2--

