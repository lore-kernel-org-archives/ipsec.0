Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796861824;
	b=sdLe6+S7lgiOuqjYoTqNuHcgSQDTd+iJP9Ym6LrLEk4OCnAzr7isxCcnJnejvAIUk4QR
	 k+cYfIJFFSztH08UbEpemb0NkjIoNlhUIsAFdEtdjOcFWKyhum8Dc1QyWvkMQZVtFOYSV
	 mtwqsmkkE/4agT2LtgF1hvVKLfU9eOcQz6+YyyI0HAWMEMejSDB23qFiJdzK7fWQSbzQc
	 Yy5rkG88nkBOpgfcFsqLOkw0YA9hU/Itw9oVpnBXTogBxmiBrfjZSKIzkmyYVQIv8rMkX
	 UxtoBPPEsMhJ1IirJQtNSpxd6yd/6v0LeWoeObk3tLCJXBKATJ6uS1X2KlYkNvmGzIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796861824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vic9zjLdJMxJgtOBWMS1RoVTpKU7lJq9n6HERNK2pZE=;
	b=SgYyyaXIhmrhSBOiy76M+loNh8wPKVI72pEwBVcu6mSqw0qI7qE3cyO0/+mEarE3Nnpm
	 3haWEgf4BkqVh/o5pLwgkEaH4mzluFpSuei/jQdm6PvKw6e+cL6XHxb/rVLTMwIF5wNyB
	 y9X09GIP3SxO28vDQGPbKrYQwbgLz+X9KIGBPcL7wdWBQ1dSc7QU1sPZuEeB6Pu1A3qGX
	 zbMwiG+LzGoFOVnOxzAnPxE5kFoC3KbObBQejArYWfa5P4RoFObrdkyQCAG7CHCxgEBWw
	 cptqkmi7C/ORJYlPPxoi720tQI2JbAvkFgmDvDf4T2mhO7AzY4E7SDgmA1oqyUZ4EwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIAcYnZ9;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFF8606A31D
	for <ipsec@lists.linux.dev>; Thu, 10 Dec 2026 00:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DFF8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JIAcYnZ9
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e42d1a7eccso339362b3a.3
        for <ipsec@lists.linux.dev>; Wed, 09 Dec 2026 16:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796861823; x=1797466623; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vic9zjLdJMxJgtOBWMS1RoVTpKU7lJq9n6HERNK2pZE=;
        b=JIAcYnZ9EdvRC2m6nVDsjLALeGbtsArTzZnZSqaxSpUMBAPghBgEJt/LFgbHHskSZQ
         BD+oEqoF2GjKF+fJRR6Pb5crj03Dk9wCR4S8JenSWgP5HjaubjfK/I2BsSe/C0m4hb+T
         hKMLu2fg4aiIugXlGrYf4iiovbIRxa2RDruQ6DlqTR6IbXhqwe1b8+8fimwANU2bSPB6
         fVp3TY6Nw7PtIx3lhq9B4Otwr0SvIaiCoC0g4DpILsA+rTiTl8ZzzQvrEaLGJWNWfcim
         iSi3dIr/rDg7jQmEE+tgGN3NyNh3+gFkegv10FmfjLDmoxd3mQTSCvrd1lyUaeTOdHS+
         HWzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796861823; x=1797466623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vic9zjLdJMxJgtOBWMS1RoVTpKU7lJq9n6HERNK2pZE=;
        b=MpArX+97yiI8sDqTxj+dMJ2R/epf/8VePAwEwfEasVHCYdR3qDBwBEtHEuulKUtPKf
         JVC8KJZny6YIj+7QPf3Iw9BWN9gLZ8T7aRBc409zrwqQuFgb6vqwxso7N9NIMkDeAyg1
         R7lptvD/PfPw60t+TCkfpziEXbAshhy2zwTTLrXUArdTk/sf2ckHtYYDHkncrR19Gatn
         +yFoc5EAA4CMBZmm3DBh9c6B9BQEsD/KxF+J8GuGV1CthDi8Th0gsY9BIIQmLOKmIs1R
         cUqrD2dXViHzAPCg5o8jOPpOgBlOjd0F02UW3j8iAZAzjReYrbSBDdTXpZU+JYO0Tz0+
         iUGA==
X-Forwarded-Encrypted: i=1; AL+hErGuPq97q0wZDev8FxNvRIbNWBUpo9oDYkCc8h+URWLJusCMXH51vp/lnNdiiHZohovDx5Vb1A==@lists.linux.dev
X-Gm-Message-State: AB4q+uEVTXpd/4GkWUb8mPRRLZ9/HXjrmGshDE/RnYu09+0l0gKDqY4p
	l3b4RL4pyWEvUh2gOFZF5AvLySAwu2z20KlWIxa/rTi3Yt6HlYpERMM0
X-Gm-Gg: AZFdTZc+yG0gZxqCp5Yh/OdwCjpIaL6BPS2eHW22jrRl1586iNR2iBjpr3TiZ7K7HgS
	lh5Fxbo1XEPczVy7xPFL2GAsmIGoWLRKIVCiADwb9GAheCGDHgye2CmPOqm+YHcXCZnPmYjQO7r
	cAKa14YvyciRaIPRXb5gE2VHD3iWx60SE4Uu6yNTPj5sTRk1N6riKW0tao12Jj2ryhtvLL1iB1X
	baffEbemeUJvUD37zix5skefI9njv+GyCEdRDMzmJQa3aItpJj0qDISH7q9muM2F6AG/6pWG84k
	MH9wosYeHgTZDAhhe/SpsgbUfGuEGsU9rH1SIKM8gi39MkaysjRFg3TM7IVasKjuqPyzs82MesI
	APbRSA+sGoqW5SPCktk7DD2Pw219uyDvz/NgvKq7KTEZyoTXweL6sV4SpSjvIOEESSnYuAsz8Jn
	jP3eIiCPFPPWV+jqDSyKgC9Nx6w7ROgsQFj4+DML/zF3WJJbSMFvL1BqNnhBjW2qp9gvHU35rdp
	4tkucnHtNewCBzKkF/A0LYjNUgvunbADPq6ynXazXvf7B6I+9Gam3xcC3mR9bwYqNkyCLx+4Eoa
	MgSaEbLdzPVKngUTeyslOqanxu0dshRF8c6Ek9G5e5OyG75wJ1yqemCR7zDq1Ut1Wxgc400oPNN
	ncUFPneINuTi+J4Wu53WZLZmBxO8TcgY8ktE=
X-Received: by 2002:a17:90a:d00f:b0:3a7:a463:54bb with SMTP id 98e67ed59e1d1-3b880e10bbdmr5070059a91.5.1796861823501;
        Wed, 09 Dec 2026 16:17:03 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm1244284a91.4.2026.12.09.16.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:17:03 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	Patrick McHardy <kaber@trash.net>,
	Joakim Koskela <jookos@gmail.com>
Subject: [PATCH ipsec 0/2] xfrm: fix BEET mode output writing past skb->tail
Date: Thu, 10 Dec 2026 09:16:46 +0900
Message-ID: <20261210001648.1707-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

These two patches fix two ways in which BEET mode output places the
AH or ESP header too far forward, so that ah_output(), ah6_output()
or esp6_output() can write past skb->tail. Patch 1 makes AH reserve
the same BEET header room that ESP reserves. Patch 2 drops IPv4
packets that reach a BEET state with an IPv6 selector, which reserved
no room for them.

The bugs were found, and the patches and their tests were prepared,
with the help of an AI coding assistant (Claude). I have a reproducer
and will send it to the maintainers privately.

Sanghyun Park (2):
  xfrm: ah: reserve room for the BEET mode headers
  xfrm: beet: refuse IPv4 packets on states with an IPv6 selector

 net/ipv4/ah4.c         | 3 +++
 net/ipv6/ah6.c         | 4 ++++
 net/xfrm/xfrm_output.c | 9 +++++++++
 3 files changed, 16 insertions(+)

