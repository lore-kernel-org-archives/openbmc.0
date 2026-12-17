Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70177606A329
	for <openbmc@archiver.kernel.org>; Thu, 17 Dec 2026 13:30:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=artisan-casalibus.fr header.i=@artisan-casalibus.fr header.a=rsa-sha256 header.s=default header.b=k5uFWmIM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jqs9m0m32z3bmH;
	Fri, 18 Dec 2026 00:30:52 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=109.234.163.212
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1797514073;
	cv=none; b=YYgruLSNHhDs2XaEUe9J7x6tWd1zxhPx5AA8nuZSxV4VnLi104NlATlpLeEJLKsuWcIRsHrh4YYYpNpQi5Xqqfb09TF80TF3n/7yLuAoQxN9YMC1abglchtDR+QdLWG8dxcVn0nUa3088bMxNerwFgmU2nyLv7SzFaYe7bcuyHW+RKUweoEEgrdreT0dSo9JRSDqiq254atSbtUTB83ZB6VzbelyHM1mCU5xO8dbpGH0G8aIi4GwAMRGmucwqHUpPnaaBf800J6yguj9wKWF2pZeNqt9I2ab5vYva5waLTkGZPlAllZE4osrBaCB9k5zJw4954dMhr8/d3Y4ZB6EOg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1797514073; c=relaxed/relaxed;
	bh=vmTEpL7YHGKuYMpZIhwWseC5fkgHJU+fjCFW7swG+j0=;
	h=Content-Type:Message-ID:Date:MIME-Version:To:From:Subject; b=mV8gMw9SsEKyIkOhV+CfUatzs+AgaSH3RpjfMUJ56gCv6cKfUeODISloqTJsGoblsVCcfds3gLMzm5esKsswGMEKppdwkukbTtzxgISF/Wm2wj1VjxOAY+Lmielms2YT8FvnsyOK1WqpdP9dZ2eTEMNEVFgGUIzUEIBCOirgyuebrZc68kKJS4kAcug+kdbWMC/rGCY+ZgTraCJu49RkHTd6/IUGo8ZOV3Eih2Ac+u/Tj8SKMHyR7AqlF94BWn3gl2xcIgsPDcu+W7QZan+oJ2i8tiHEig6zgS6bXdEtjHTx+5MRPUQG5w6bYSlgET5M5r6Tumg8dyzvQNoO+Rq08g==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=artisan-casalibus.fr; dkim=pass (2048-bit key; unprotected) header.d=artisan-casalibus.fr header.i=@artisan-casalibus.fr header.a=rsa-sha256 header.s=default header.b=k5uFWmIM; dkim-atps=neutral; spf=pass (client-ip=109.234.163.212; helo=please.jabatus.fr; envelope-from=henri.appert@artisan-casalibus.fr; receiver=lists.ozlabs.org) smtp.mailfrom=artisan-casalibus.fr
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=none dis=none) header.from=artisan-casalibus.fr
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=artisan-casalibus.fr header.i=@artisan-casalibus.fr header.a=rsa-sha256 header.s=default header.b=k5uFWmIM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=artisan-casalibus.fr (client-ip=109.234.163.212; helo=please.jabatus.fr; envelope-from=henri.appert@artisan-casalibus.fr; receiver=lists.ozlabs.org)
X-Greylist: delayed 474 seconds by postgrey-1.37 at boromir; Fri, 18 Dec 2026 00:27:50 AEDT
Received: from please.jabatus.fr (please.jabatus.fr [109.234.163.212])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jqs6G4cnTz3bl5
	for <openbmc@lists.ozlabs.org>; Fri, 18 Dec 2026 00:27:50 +1100 (AEDT)
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-MailPropre-MailScanner-From: henri.appert@artisan-casalibus.fr
X-MailPropre-MailScanner-SpamCheck: not spam, SpamAssassin (not cached,
	score=-26.078, required 5, autolearn=disabled, BAD_PH 0.10,
	HTML_MESSAGE 0.00, MED_SPX 0.80, SPF_HELO_NONE 0.00, SPF_PASS -1.50,
	SUKA_20 0.01, SUKB_11 0.01, WHLISHOS -25.50)
X-MailPropre-MailScanner: Not scanned: please contact your Internet E-Mail Service Provider for details
X-MailPropre-MailScanner-ID: A9D26E0345.A076F
X-MailPropre-MailScanner-Information: Please contact the ISP for more information
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=artisan-casalibus.fr; s=default; h=Subject:From:To:MIME-Version:Date:
	Message-ID:Content-Type:Sender:Reply-To:Cc:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:List-Id:
	List-Help:List-Unsubscribe:List-Unsubscribe-Post:List-Subscribe:List-Post:
	List-Owner:List-Archive; bh=vmTEpL7YHGKuYMpZIhwWseC5fkgHJU+fjCFW7swG+j0=; b=k
	5uFWmIMjZWnU+aEoFL9+0C9KRkN964nd1sVUfN2ifP3MJU9OM7ame985YLpxeFYxd2dg2+U4tRlhF
	z32JC14e2UFgXcIfVtKEi9bDNXeblmKwglgJjnQVzf/rBQWeZ0YybVWPvEbv3ME85Y102yh7M5CqK
	n8ax6bJqE55QB0n2Izf0gcKPWGTvZ+muocpb2sV62mANrgEAzqvDgZUMkaEfpF5AIsLcBXHlV64Fv
	dskw3yj+MwT79oePsehLtvS2QcQzOWgRZq4wkJYunprb56PXjbRGFRSEjvs4OyI1d4exxF3ne5J79
	eI4SlvX2sLh32EJU2iB3jOJecj4e3epGw==;
Content-Type: multipart/alternative;
 boundary="------------10tqFJ0y32VwIKTyWUr3CEwL"
Message-ID: <2ab3d744-d132-4d19-9b0d-5bacf1b9f2e3@artisan-casalibus.fr>
Date: Thu, 17 Dec 2026 14:19:14 +0100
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
Content-Language: fr
To: openbmc@lists.ozlabs.org
From: Henri Appert <henri.appert@artisan-casalibus.fr>
Subject: IPMI FRU manufacturing date rollover in November 2027
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - menthol.o2switch.net
X-AntiAbuse: Original Domain - lists.ozlabs.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - artisan-casalibus.fr
X-Get-Message-Sender-Via: menthol.o2switch.net: authenticated_id: henri.appert@artisan-casalibus.fr
X-Authenticated-Sender: menthol.o2switch.net: henri.appert@artisan-casalibus.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a multi-part message in MIME format.
--------------10tqFJ0y32VwIKTyWUr3CEwL
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hello,

I am conducting independent research into date representation limits in 
embedded systems.

I understand that the 24-bit IPMI FRU manufacturing date field reaches 
its limit on November 24th, 2027.

I noticed that the OpenBMC Entity Manager implements a rollover 
convention in the |formatIPMITime()|function:

https://github.com/openbmc/entity-manager/blob/master/src/fru_device/fru_utils.cpp 
<https://github.com/openbmc/entity-manager/blob/master/src/fru_device/fru_utils.cpp>

Could you please clarify whether this convention is coordinated with 
other FRU implementations and manufacturing tools?

I am also wondering how the special value |0x000000|, defined as 
unspecified in the FRU specification, is distinguished from a date 
immediately after the rollover.

Are there any interoperability tests, recommendations or additional 
technical discussions available on this subject?

Thank you for your assistance.

Kind regards,

Henri Appert
France

--------------10tqFJ0y32VwIKTyWUr3CEwL
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 7bit

<!DOCTYPE html>
<html>
  <head>

    <meta http-equiv="content-type" content="text/html; charset=UTF-8">
  </head>
  <body>
    <p><span>Hello,</span></p>
    <p><span>I am conducting independent research into date
        representation limits in embedded systems.</span></p>
    <p><span>I understand that the 24-bit IPMI FRU manufacturing date
        field reaches its limit on November 24th, 2027.</span></p>
    <p><span>I noticed that the OpenBMC Entity Manager implements a
        rollover convention in the </span><code dir="ltr">formatIPMITime()</code><span>
        function:</span></p>
    <p><a
href="https://github.com/openbmc/entity-manager/blob/master/src/fru_device/fru_utils.cpp"><span><span><span
              moz-do-not-send="true"
href="https://github.com/openbmc/entity-manager/blob/master/src/fru_device/fru_utils.cpp">https://github.com/openbmc/entity-manager/blob/master/src/fru_device/fru_utils.cpp</span></span></span></a></p>
    <p><span>Could you please clarify whether this convention is
        coordinated with other FRU implementations and manufacturing
        tools?</span></p>
    <p><span>I am also wondering how the special value </span><code
        dir="ltr">0x000000</code><span>, defined as unspecified in the
        FRU specification, is distinguished from a date immediately
        after the rollover.</span></p>
    <p><span>Are there any interoperability tests, recommendations or
        additional technical discussions available on this subject?</span></p>
    <p><span>Thank you for your assistance.</span></p>
    <p><span>Kind regards,</span></p>
    <p><span>Henri Appert</span><br>
      <span>France</span></p>
  </body>
</html>

--------------10tqFJ0y32VwIKTyWUr3CEwL--

