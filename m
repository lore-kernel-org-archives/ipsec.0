Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.216.41.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796265333;
	b=soFDfWgCaDWkfQ3a6Hlte3UQ7ar8NJRXDT1iTPTRZj4mzFwZDBzOBrskbNY6/pzVQg1o
	 MFZE2XmC5sIsYNRmYOOgPcjaZHU1bohqakjGoJpUY12IYEkMmu9xNCUxHL77ETcuHaxLk
	 7UpXIsVHz6S/pbvISjy3C84TZl9vQEDsOh6BYz+oFOB2LQI40AoAm2XcirS5D8eWPNImK
	 aFDLm+q+xSt7ktCGlbW/goxaFO1VX0BckFDv8iBemxGidgRiIJVino9nSUYDm4k9Od42A
	 ZMJ/EG4SRaPxEggSA5LyIbFyG1tEmzVSOtW0qN0lJjGEt49L+MpL6YbmkAXBXL3WFAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796265333;
	h=DMARC-Filter:Received-SPF:Received:From:To:Cc:Subject:
	 X-TERRACE-DUMMYSUBJECT:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-TERRACE-SPAMMARK:
	 X-TERRACE-SUPERWHITEIP:X-TERRACE-SID:X-TERRACE-CLASSID;
	bh=vBBNk5yCR/XFBQEogUHCnmODraF+LfzkPgpCOMnGKZU=;
	b=fB35I8BGACOQXKfs5EdeF914Rx8wl6XX1DIUVrFgeGGAwEHdWCxbMAmVcdiEVtpEXrTw
	 0gd/0iIKMvhYD1yPtW0PXruKK4seTsi0AeeCWnZUgoFK2gqzo+s742XkDAb96ub6XO9RT
	 mb87pwca94paY2Yw3ajc0jEqbOR7x8xdJUPb7X85h1sgrX8O7wJ/W3vNKjKuVsUZ4Pk22
	 oAGRCzfKv81JTYiBdmRfGb6DuuNJG9EaYuCYHT29fJDniDh7f+ngOiNWJF78O68TT6FzE
	 XNgdmNkTp7BpafUjy9R7h4NoDbg4MnLRX5KEbU5wQDuG8BwIiXQFbIkDsoSpgGTDUrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pribit.com;
	spf=pass smtp.mailfrom=pribit.com;
	arc=none smtp.remote-ip=35.216.41.104
Received: from prod-dose-smtp-2.daouoffice.com (prod-dose-smtp-2.daouoffice.com [35.216.41.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94744606A32C
	for <ipsec@lists.linux.dev>; Thu,  3 Dec 2026 02:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94744606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pribit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pribit.com
Received-SPF: SoftFail 
	client-ip="106.245.249.210" envelope-from="his1415@pribit.com" 
Received: from [106.245.249.210] ([106.245.249.210]) 
          by prod-dose-smtp-2.daouoffice.com ([10.37.10.9]) 
          with ESMTP id 1796265289.103939.140287189849664.prod-dose-smtp-2
          for <>; 
          Thu, 03 Dec 2026 11:34:49 +0900 (KST) 
From: Hong In-su <his1415@pribit.com>
To: steffen.klassert@secunet.com,
	ebiggers@kernel.org
Cc: antony@phenome.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	sd@queasysnail.net,
	andrew+netdev@lunn.ch,
	csh0052@gmail.com,
	oss-drivers@corigine.com,
	linux-crypto@vger.kernel.org,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	his1415@pribit.com
Subject: Re: [PATCH ipsec-next v4 0/4] xfrm: add ARIA CBC, CTR and GCM support
X-TERRACE-DUMMYSUBJECT: Terrace Spam system                                  *
Date: Thu,  3 Dec 2026 02:34:48 +0000
Message-ID: <20261203023448.64310-1-his1415@pribit.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <aw_YINcm2NPEPSl4@gauss4>
References: <aw_YINcm2NPEPSl4@gauss4>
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
X-TERRACE-SPAMMARK: NO       (SR:31.14)                     
  (by Terrace)                                                  
X-TERRACE-SUPERWHITEIP: pribit_com_packetgoOS
X-TERRACE-SID: 1796265289.103939.140287189849664.prod-dose-smtp-2
X-TERRACE-CLASSID: Terrace Spam system                                      

Hi Steffen, Eric,

Thank you for your feedback.

I understand the concerns about interoperability and the
maintenance cost of supporting additional algorithms.
However, I would like to clarify a few points.

WireGuard and IPsec have different design philosophies.
While WireGuard deliberately uses a fixed set of cryptographic
algorithms to reduce complexity, IPsec is designed to provide
cryptographic algorithm independence and flexibility.

RFC 4301, Section 2.1 explicitly describes cryptographic
algorithm independence as a design goal of IPsec, including
the ability for different user communities to select different
sets of cryptographic algorithms.

https://www.rfc-editor.org/rfc/rfc4301.html#section-2.1

While AES is currently well supported and considered secure,
no cryptographic algorithm can be assumed to remain secure
indefinitely.

DES, MD5 and SHA-1 were once widely accepted and standardized,
but advances in cryptanalysis and computing capabilities
eventually led to their deprecation in security-sensitive
applications.

This is not to suggest that AES is currently insecure or that
ARIA is inherently more secure than AES. Rather, I believe
that relying exclusively on a single block cipher may limit
our ability to respond to future cryptographic developments.

Preserving cryptographic agility and maintaining viable
alternatives, rather than converging on a single block cipher,
is consistent with the design goals of IPsec.

Furthermore, ARIA is not a new cipher implementation being
introduced into the kernel. It is already supported by the
Linux crypto API and has been supported by kTLS since commit
62e56ef57c04 ("net: tls: Add ARIA-GCM algorithm").

The proposed XFRM changes reuse these existing implementations.
I acknowledge that extending their use to XFRM introduces
additional testing and maintenance requirements.

Regarding IKEv2 codepoints, I agree that standardized
assignments are important for interoperability between
independent IKEv2 implementations.

However, XFRM is independent of the key management protocol.
With these changes, users can configure ARIA-based IPsec SAs
and policies directly using "ip xfrm state" and "ip xfrm policy",
without involving an IKEv2 implementation.

To verify this, I tested ARIA-CBC ESP tunnel communication
with HMAC-SHA256 on Linux 6.8 with the corresponding XFRM
algorithm descriptor backported, using only iproute2 commands
without an IKE daemon.

All five ICMP echo requests and replies succeeded with no
packet loss. Both XFRM SA counters and packet captures
confirmed successful bidirectional ESP communication.

While manually configured SAs are not a substitute for
automated key management in production, the absence of
assigned IKEv2 codepoints does not make ARIA support in
XFRM technically useless.

Nevertheless, following your feedback, I have contacted IANA
to inquire about obtaining the necessary IKEv2 transform IDs
based on the existing ARIA IPsec Internet-Draft:

https://datatracker.ietf.org/doc/draft-nsri-ipsecme-aria-ipsec/

IANA has acknowledged receipt of my inquiry, and I will wait
for their response before proceeding with the next revision
of this series.

Thanks,
Hong In-su


