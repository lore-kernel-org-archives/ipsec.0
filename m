Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891982;
	b=197fg5XjA39XXEReMU+yuJJ49lhZRol6824aWzl80a8jVosgWirjEL+Mcd6hjJt2ODAu
	 RIwCLOBVdYe6Yl6XQM75lU7S+yLVOdW8XMBcE0YNTM5FLDHXiZZ7TEFaZkzpHLa6mnKsa
	 oaMOIQxm5drFjtH2qrZr4jOG3ZEOLIMJ/Oy5imRspxr4EguzhhOY7Mimx4Lp1LKZHFi6b
	 9+sqgqBve1zx2Aisc7viJB5WleHODMpotXHpM2b+dyYfAWtfxI0I22xUqFGojH/TwTj5Q
	 2Zp3wLOkKaGpDcEHXnLEarc7z24yFJ/4zDwAr2tATzCxBeQQMw89+iDLLBEAX6XgI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891982;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=JqVucHWzh31BbLCHUp5N2moXb6RslyPMhoAOz6d0hZc=;
	b=Hhy4ejbnFCpuaurMyGFxeuTZEXylwvVU96IZTBsTDgVOH9N2gjZe8v2xIDmRdqfCgwZr
	 ZgSXeGAl8chntkzwM/iMRKorQ+L8aVPe/4xCDQppvvWul8ArEtfsaFoqs0nW3hOx8qksa
	 aitmAox1W04cHmIlr2a3fOHzZVdLZQedJjh3e3CopNVDQWrTMKqOJTWO5nsR+8Jde2RVU
	 m/oXcg/aom13di3XoL/cpCYSqMJ4cZuRkmNm4SNCL5q8E1vuCbgjvOmZyK9+uSHAnQqYs
	 wES6zfqwoGY+Cb2kGsdVa3RT/dK39SG0DzW5CrH4iFXFmkYu2fHJFI81ft8vAiowT8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=wXoISZlF;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NdkbCT6K;
	arc=none smtp.remote-ip=23.251.234.1
Received: from e234-1.smtp-out.ap-northeast-1.amazonses.com (e234-1.smtp-out.ap-northeast-1.amazonses.com [23.251.234.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48779606A31A
	for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 08:39:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48779606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=wXoISZlF;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=NdkbCT6K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796891981;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=JqVucHWzh31BbLCHUp5N2moXb6RslyPMhoAOz6d0hZc=;
	b=wXoISZlFTWihXx3gIRakw4gqJ8bZkqeavIb7pJduMeHGTwPA+0TsnCD8sbNOEjgn
	ZLcZcXavXTGzcq+Wa3wP6q//PF4Nki64iHiz5sDUQNV5p4G2QMgG4MCQo4W6a5ozZXU
	lT4obFXHjbJhr5qYTGC3Vy2SBHgDcdtzsbYKaw1dZVFpwjtCb12qWJWLx+bNklj/y7o
	N1w+3Al14yVtMiWEy2qpVEq2l+3EgsVk607hWcgPnn0qgLzGOJQIIDv0B6BD31ZuuKA
	kKe22iY8kSLv1XZUDd8bgYiFXbpp3nyUMZ4MPyUyotaqjX83lL1FaeHHWI+pcblJEJK
	GFn25hAT4g==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796891981;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=JqVucHWzh31BbLCHUp5N2moXb6RslyPMhoAOz6d0hZc=;
	b=NdkbCT6KKrT8+v3TRP3bMGhGKPvOZXKDKvubLv9t7LrrbMRM5+9hE+euEb5In9jy
	OlI2JNc4dNN4/oHSG5ha96J6G3YFnZzZeT7/PmEeavPwZo96dBGkzD8+1heLBB85F+a
	v/TKkpwC+sw3GvgLMV9mDKhhzacplNIKa9QvfLK0=
From: Customer Care <care@chinamailservice.com>
To: ipsec@lists.linux.dev
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8C=E2=80=8C?=
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f1bb4e6-b19bb227-1506-4e50-a0da-b6421a9a26de-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 08:39:41 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.1

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8D
