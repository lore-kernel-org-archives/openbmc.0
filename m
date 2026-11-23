Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2607606A31C
	for <openbmc@archiver.kernel.org>; Sun, 29 Nov 2026 23:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eijZQac2
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jd3DT35KVz2yDc;
	Mon, 30 Nov 2026 10:25:45 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=pass smtp.remote-ip="2a00:1450:4864:20::62f" arc.chain=google.com
ARC-Seal: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1795431269;
	cv=pass; b=DdMhDuGDJCridPVnpXXshg5lnARqw4uNQyMF4xpCYHJE0GGHejkWqh3SpUWGxQGG7Gr36yfvsfqY15HqMIRtQD0yLpS/qXqeqvFFjzUA4l3Kb+X0vPGYVxrOIWVHBA5EoCXZEG4Ytb7pjBmYUE0WypR+/3d7eKRGtBIVMefmg9c77/uV3f6O4npmMKkzNhLvYFy3ebCpjmZP3waxBCopkfY65jM9tebbqpFv+oHeF9bVnwoiJm4tCwEgOXwETXDTy38aE9HZ16jA908J+bP26Lc/PNXX2U8/DO6ExwjKUBaZij7b4jBDacVWIg7qbiEh2aac2YFvYUrAoaGukogxCw==
ARC-Message-Signature: i=2; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1795431269; c=relaxed/relaxed;
	bh=72fgRsUn6XwAYEk7X/b28XRNE9hXOZ5qtz7NBquYH80=;
	h=MIME-Version:From:Date:Message-ID:Subject:To:Content-Type; b=iUWfBtHEaj9UksnLZvPGHPHpEuJEliKJGlYvkP8oBLS2H+l0Sirx8wiszMlBQ1LmX4ARO/hM+wbicuFKHfQQZoiXn4MU31K3nHoS6tJp4zQfntYC9mj88J8nFLcjjBxacghXx1IIKWT49IxNReMRqm76OOKFzgAUZhGOx7unzRWz+ztjjWpCCGuoTw9vD7sQs5dHV6Od395Svx3Gm2bMsQiEkc8BgeSsbYabFjZY3c2Rsu0oy4v9NhQxHgpTpnEvP7jfbHrA/g8s1yez3r+CSe4ywwEoOXBr8+sDmqH/cq+b1D5sM35Vr/4g/VUb4iYzmlJLW0Udlcty2NKI3rGiVQ==
ARC-Authentication-Results: i=2; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com; dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eijZQac2; dkim-atps=neutral; spf=pass (client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com; envelope-from=adi0x90@gmail.com; receiver=lists.ozlabs.org) smtp.mailfrom=gmail.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eijZQac2;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=gmail.com (client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com; envelope-from=adi0x90@gmail.com; receiver=lists.ozlabs.org)
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com [IPv6:2a00:1450:4864:20::62f])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jY2rM6TLmz2xH7
	for <openbmc@lists.ozlabs.org>; Mon, 23 Nov 2026 21:54:27 +1100 (AEDT)
Received: by mail-ej1-x62f.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so595956966b.2
        for <openbmc@lists.ozlabs.org>; Mon, 23 Nov 2026 02:54:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795431263; cv=none;
        d=google.com; s=arc-20260327;
        b=UUwSaymUDjb8jgMBgzHwQ3dD/4EOU8VyMsNSlmlj609Ru+Ga3zEQiIQ5lTHjaUTP1a
         +EjpsvvXA2f/M+lRm56+DL+jn+v/OyzworrWpmZFG2c0BVpEuaGvSoqutJDeAMPaNXeq
         +9x6gDSHYZxqotI6gVxEUypUCdwyIMhvT1IQ8H9kBmq16ivu7kaFIciiiIu4TdtsmVSZ
         WUbAkqskyGaFac0f0NKdFDwLowDU1UmRZJfLVQPu0DLntOJv2Oef1Gt3f40oLGUDwdIW
         PL/mHH2XETKjXqUh6qSQRmq8E6hA/1NTv2Y+zCzun/QqgvFrN/NkYcSA6+eQeJRE+8rh
         iU8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=72fgRsUn6XwAYEk7X/b28XRNE9hXOZ5qtz7NBquYH80=;
        fh=B5hptedw+6RyGR/i2ArH91xOt8ZhRewMTnM2T7RVmak=;
        b=SekJ/XqzZJg/6ThcDgKVYLN1pd5l61lxspvvaQmvsivK+rZFPbl73KO7cz1LnxG+0b
         6upB5ddyNU4Hy3cPHl2+Wb2vhH6QHOae7jVls1CoAB+bpnJXO1RBnSqu6BIGxYR8C+uc
         HGnokVDUsujo/DcqFG0dlLqQWX1iTuvEzIRIxAaoF+dTqpJ6dF3mU2OL1esxq63XfbsM
         SekqHNm5NWL5qTGBjqoW+JfQlxEwuhUfHXfs7v5K2G9t9bgSXBXAOZpccassW8nR9k7s
         TXj7KzOUmcvs3mn+yuDxbREYiVZEAR+sf8+uw2X2ryi277GjCgbTNsbQIc6zFCVcxZBQ
         CWhg==;
        darn=lists.ozlabs.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795431263; x=1796036063; darn=lists.ozlabs.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=72fgRsUn6XwAYEk7X/b28XRNE9hXOZ5qtz7NBquYH80=;
        b=eijZQac2wgyuEX4aHDXvOgB3SHWamPY4hLG3OJo7UKz1FnxK59EmvyLmTtcRN0+I5L
         aAxqDpxZLSchbuaGXpQ/pp1qIDTPgPnrC21ysJ2HWoCZFLbHvtxR/FPW2TiS/w/9AVef
         qlFRIJqZ+Zgmc24J1frc/iSvXyJ9ZHC+8EghC04e66sPZaRu0H5YGgka1iFDJaaTFQzi
         6H9nTsiLCOSjERDbYw5llj9RRPQjUL8EJY52rBY0GqG9ZZ9cf29/wE5II10XHjTdxeLW
         /S3VfHS1Lgk5YqnNKkid/pIFrUJla6Mx8/VTWxCdU01Vy5ERFwATspjVE05OPSjK5vSl
         yEaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795431263; x=1796036063;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72fgRsUn6XwAYEk7X/b28XRNE9hXOZ5qtz7NBquYH80=;
        b=FczlprXh6o6YSaMUKPwL4lzhG0oFQZMIhAA6aL45vD5JjIFIxEJtn8Efo0/VMMdPy6
         9kn3YvjA/hKSwyyTuKa6ayZwl7s2jr8Oiei//cq1C1hK9oAo7Y2H+ryiF6a6XEx2DaK6
         JImu/pfTiyT4D3a0GTxV/GUZng0uWpejIUcO+4Bb8XJRhdD3bxeOUqpvMPfQehS52vJN
         x57ezUpKiOP2Qt4AvTEk17xEfzI5E2lDrt5+uYooDcProaBGe6rCcP//Um45qCWsjCHv
         BlzRjSqfMBUeF4iyyinkiYaS3VXq3pFtOugy/yBs6Ck+pHt4lguLSOlMdzbA5xIJi9Mc
         i8cQ==
X-Gm-Message-State: APuU4Z9nc0IdZGFewPkKUBk7ye2abeZ4Pj8iNds5Pd0/Dy88ouhEPUXA
	YLurre7Ly1i0yR4Jl6keAdk7klqF54bNu6ssmpG1sf3qy+a/GG+QwXDfouJOFGMgYSvQp3QHwHN
	HSSAyLuKHCzeOhwDXOIbCY6eE6ThBItMU2fUXhjM=
X-Gm-Gg: AZFdTZdYQdOFpPiwQSZBSV4KzwlhM2u0KSKJbkI0pDNeuAq4oAw41unYufSayNeOwS7
	WoMIReyk5Wf0Eoz/LUFiyzewxCzDZS5DFWXidbeQy8ttkGHEO0hr5Qnya6RIfvdIhh17+78I2e1
	8Vr4mOG85+QoE778moeAPuKVE8/JjwJ6akX6UPB3fpXsDVwyJT5b9Vdxb7UAECYWwe/TG0VaLJ6
	bnRLArBFOmhDWe+emm0fofD4rRy8ycaQDXZzVUlV81i0q7RSw3tsMS7IHyd7cQn3gEPrB3iA+IB
	BaFIH/9vkxdVvUYI7z3VrMn8Mwny6TuDbucPhRwb1egZjk9rIhRwoQS8RsPftD75UGOM6RAEvDe
	pgE9jVUpgNthoKC7wioX24ESjZqCkCOivISNebmZsq1HMLtXKu58D30j70MmgYrV1T/NOiUmPND
	i3zlxUSnAcF8Ss+4K8IE8T5AXC5qb/OOv+4J8Tc4WnerLvgpGyAJRN68otA2Yv21vr0d6cEA==
X-Received: by 2002:a17:906:b758:b0:c2d:bd87:7fa7 with SMTP id
 a640c23a62f3a-c513ab0c35fmr642493466b.24.1795431262680; Mon, 23 Nov 2026
 02:54:22 -0800 (PST)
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
From: Aditya Gupta <adi0x90@gmail.com>
Date: Mon, 23 Nov 2026 16:23:56 +0530
X-Gm-Features: Aa3M54p176z7-yk8-dllvGNMg38qmFwlpPp7rxwlReSUy-9EJ0d3SGKCnsXOjFw
Message-ID: <CAA=gzfAPQoKAamR6Rcy-W+MYO=T-VLcAdTXvyz2kBo+1SJE-Tg@mail.gmail.com>
Subject: CLA approval request for Gerrit account adi0x90
To: openbmc@lists.ozlabs.org
Content-Type: multipart/alternative; boundary="000000000000a17cfb0660ef6a0e"
X-Spam-Status: No, score=0.2 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--000000000000a17cfb0660ef6a0e
Content-Type: text/plain; charset="UTF-8"

Hello,

I submitted a signed OpenBMC Individual CLA to manager@lfprojects.org on 30
Oct with additional follow ups.

Could a maintainer help get it on file and approve my Gerrit account
(adi0x90, adi0x90@gmail.com) for CI?

My bmcweb changes 97317 and 97318 are currently blocked on "User not
approved, see admin, no CI".

I can resend the signed CLA privately if needed.

Thanks,
Aditya

--000000000000a17cfb0660ef6a0e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_default" style=3D"font-family:arial,he=
lvetica,sans-serif">Hello,<br><br>I submitted a signed OpenBMC Individual C=
LA to <a href=3D"mailto:manager@lfprojects.org">manager@lfprojects.org</a> =
on 30 Oct with additional follow ups.=C2=A0</div><div class=3D"gmail_defaul=
t" style=3D"font-family:arial,helvetica,sans-serif"><br></div><div class=3D=
"gmail_default" style=3D"font-family:arial,helvetica,sans-serif">Could a ma=
intainer help get it on file and approve my Gerrit account (adi0x90, <a hre=
f=3D"mailto:adi0x90@gmail.com">adi0x90@gmail.com</a>) for CI?=C2=A0</div><d=
iv class=3D"gmail_default" style=3D"font-family:arial,helvetica,sans-serif"=
><br></div><div class=3D"gmail_default" style=3D"font-family:arial,helvetic=
a,sans-serif">My bmcweb changes 97317 and 97318 are currently blocked on &q=
uot;User not approved, see admin, no CI&quot;.=C2=A0</div><div class=3D"gma=
il_default" style=3D"font-family:arial,helvetica,sans-serif"><br></div><div=
 class=3D"gmail_default" style=3D"font-family:arial,helvetica,sans-serif">I=
 can resend the signed CLA privately if needed.<br><br>Thanks,</div><div cl=
ass=3D"gmail_default" style=3D"font-family:arial,helvetica,sans-serif">Adit=
ya</div></div>

--000000000000a17cfb0660ef6a0e--

