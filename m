Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917461;
	b=Unws19POW1vNbiOC7fiJ+wPxmdQnzmKogR3ecEcbY3z44EhQxc2KvkymjyNBK/GoY29n
	 O2s90sZ+mPadn9gpAUM3Nouu+R+8Y5L2TkRRWa2gRtE2FxTNEUk7OLc+yyHB7GbGkg3bm
	 QIUZLt0HRhpZicmfUUAGXjGnWT7dM6W55Ra0ivJfNPUfx175uu4yzVni6eSzydsOuwdbI
	 qN/nHbijYNj7N8fF9IzdbGv4LUUwM+B7yGG+i13F6dM93cnAUR6CnOaaQes89+qTtcbfw
	 XHP6ZiTwc/OYKq9ggX4qES2oEcdfomsPuRrixSKdZ5xwZKEquFYux0vgytjc27ZDPPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917461;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=dZgvma0LxG/4jNpfYKJ3lvg5I4Zy4+7T72pR87jUx0Q=;
	b=0eAO2qxBFG2tQl5EvJ/S6bjhiI/yYehQJt3tG2eQDOfU8xPdJZl9YffyS0uUlXwalP1i
	 HraDeV3FRNDIAUu1UklulczQYk1i8qAE32/HtLE/ZKTqStrTsjGy/Z9Yq6xGl6pbz1lQp
	 Dg0zsqCEGK+VYqzs2E5LcSUWLGj4bv5Tj8SicLn1Oh0rH/s80JonwWNvwU2elURgoJRti
	 mdDE9ajTltoBYadjgomuuj8Ks3oZ+DAA7MvkplNNvnxvUKxwrXqKXylatN1zcWXIRsw+y
	 L7VIBc0HFTic86O/uYWeIYMrGRAXPX7dyIMQGR1MwQfQOXnx5BWQdL8pGPA2qi4RVeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=QRW4h27z;
	arc=none smtp.remote-ip=203.205.221.210
Received: from out203-205-221-210.mail.qq.com (out203-205-221-210.mail.qq.com [203.205.221.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52AE606A339
	for <ipsec@lists.linux.dev>; Tue, 22 Dec 2026 05:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52AE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=QRW4h27z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797917457;
	bh=dZgvma0LxG/4jNpfYKJ3lvg5I4Zy4+7T72pR87jUx0Q=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=QRW4h27zc2QzCKfj8cUXVIZ09Xlsvz0B1yxzbY2xBh2ZJbPj2BfPfNXpxVZnjYB8l
	 RrpSMu9h7eS9YQW0f24tNFJp5laH7U43jKWkmq5QO4jCMhFg4iZer89Os8vDWR4f/w
	 Jt7MlKte4O2KTSeMLgc0CzSnqKxwYkf97+DAFAJk=
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
X-QQ-XMAILINFO: NYXujF6GSy/Nqg0Rr3z21rn/Mi5toxHT8PPOUJLJLOLKP42ajYw+WWRuOdJZnJ
	 +/8n3OoWZdXybJ4dgSXn+oemCJCpofZyxPT0VUUw3xCYUWiJCHgb7DJSQaFVySByutX1HpM9jI9WU
	 kiUiBW/AZT+aVq7czpUXZ4FSBdTtg97OuM8w6xVu59q+ZARqouaPHPY6h2SGlPPDUFpwiTG/iftBY
	 Dwcjr/ujHW5TXyeZ7Ve6TgUDGa//GvZovWDMxI1xFhM3nouKYnL6rjZyawlg5yynI6s34CVjiUGl4
	 OrW1a5ZPacLynvba1m/cmxw+YDwR0YNqetDGL4fu5E0MP7Uk9LcRoOt5HeT6NwtK2D7PNjDfeADaD
	 vLKpcipBzGXZ06kY+sBMvbNKh10NYn3hizHuy9yflz8z9Tb1GpdfMAqLN3MS4mOR5cF0OoMhj9EIO
	 xwOH38FAb0sLXA2yJDLl7apE3GoX8hSn4ZgbYsAoelmTWgja1I9kq5ZHdCkwPQRisr2H7Gxo79D8K
	 FHBvYDOwGFW0OFg3N9W/sqJgjLdemLNhhzCSIh9YFuS5hRpDUH5ndNJUFlK8X0j6faQ2o1/rQm9Xj
	 VQk/Zp4CzPkWoKHuvLOy/z+JJJNkSvD2jthv+DwrzZnm0O6HIVsJVyNkTEcGX+pCQvqPzkI/avs9v
	 vrDNyGEjplTzhfO85Mli3MZUMSns4DNYJXdk9AdsfbMFqHkNmG7/nhccI2xb4G0eLahzQxbc6ETUx
	 GPO3BjJ8Lh+dbR4yUztzsiOhpQ6P5TlgRMXgk2PudbENrgNgtO5+fXbBncubsLjaLWp9q2JFCmT/y
	 ZbnaN8KkaW7XgnbNfOKSNFQnP74uQoOJvzgYVB3XvIezIpfT/4INFdE9zpQfqgbPRuYZEFmo/c5+X
	 qS3BjqyFF/q3skdaNhWDM5YW0tDXnQFIUU9p990YBLl2wzV02Elwg/ZPMZZZs/Qozo/0r3mQRUtDa
	 qg/vYOP8jtn+YrUIGosTl5zr5J7Oq78IxjJ3ti/ZSZ3Qqwe05hem27+GBb+BaUzxebShMVVBfglCT
	 WC6Rq1in6wbnJBCVBtBxr2vVqhq39MOBnoJitgk0czFhOdK5rsU1FU9nk/alXtSjdAksHGerKHjlv
	 OcoLude/KobLXaygA4IuxEwvBVmmDm+qSRU=
From: "=?utf-8?B?ZXZhbmdhby5kZXY=?=" <evangao.dev@foxmail.com>
To: "=?utf-8?B?bmV0ZGV2LWJvdCtzaW5mbw==?=" <netdev-bot+sinfo@kernel.org>
Cc: "=?utf-8?B?bmV0ZGV2?=" <netdev@vger.kernel.org>, "=?utf-8?B?aXBzZWM=?=" <ipsec@lists.linux.dev>, "=?utf-8?B?SGVyYmVydCBYdQ==?=" <herbert@gondor.apana.org.au>, "=?utf-8?B?U3RlZmZlbiBLbGFzc2VydA==?=" <steffen.klassert@secunet.com>, "=?utf-8?B?RGF2aWQgUy4gTWlsbGVy?=" <davem@davemloft.net>, "=?utf-8?B?RXJpYyBEdW1hemV0?=" <edumazet@kernel.org>, "=?utf-8?B?SmFrdWIgS2ljaW5za2k=?=" <kuba@kernel.org>, "=?utf-8?B?UGFvbG8gQWJlbmk=?=" <pabeni@redhat.com>, "=?utf-8?B?Q2hyaXN0aWFuIEhvcHBz?=" <chopps@labn.net>, "=?utf-8?B?V2lsbGVtIGRlIEJydWlqbg==?=" <willemb@google.com>, "=?utf-8?B?U2ltb24gSG9ybWFu?=" <horms@kernel.org>
Subject: Re: [PATCH ipsec 0/3] xfrm: iptfs: fix skb ownership and packet reordering bugs
X-Mailing-List: ipsec@lists.linux.dev
List-Id: <ipsec.lists.linux.dev>
List-Post: <mailto:ipsec@lists.linux.dev>
List-Help: <mailto:ipsec+help@lists.linux.dev>
List-Subscribe: <mailto:ipsec+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ipsec+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ipsec+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Tue, 22 Dec 2026 13:30:55 +0800
X-Priority: 3
Message-ID: <tencent_D16BDDBEF213B260EE19779534878B7E7707@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <20261222-b4-wave1b-iptfs-v1-0-f0ccb2f9f18c@foxmail.com>
	<179791678989.3287.9788164993534613001@kernel.org>
In-Reply-To: <179791678989.3287.9788164993534613001@kernel.org>
X-QQ-mid: xmsezc57-0t1797917455tqom8cs29

PiAtIEhvdyB0aGUgaXNzdWUgd2FzIGRpc2NvdmVyZWQsIGUuZy4gaGl0IGluIHByb2R1Y3Rp
b24sIGhpdCBkdXJpbmcKPiAgIGRldmVsb3BtZW50LCBzeXpib3QgcmVwb3J0LCBtYW51YWwg
Y29kZSBpbnNwZWN0aW9uLCBMTE0gb3Igc3RhdGljCj4gICBhbmFseXNpcyB0b29sIHNjYW4u
CgpIaSwKClBhdGNoZXMgMSBhbmQgMiB3ZXJlIGZvdW5kIGJ5IG1hbnVhbCBjb2RlIGluc3Bl
Y3Rpb24gb2YKbmV0L3hmcm0veGZybV9pcHRmcy5jIHdoaWxlIHdyaXRpbmcgbG9jYWwgZnV6
emluZyB0YXJnZXRzOyBwYXRjaCAzIHdhcwpmbGFnZ2VkIGR1cmluZyBMTE0tYXNzaXN0ZWQg
Y29kZSByZXZpZXcuIEFsbCB0aHJlZSB3ZXJlIHJlcHJvZHVjZWQgYW5kCnZlcmlmaWVkIGlu
IGEgUUVNVSBWTSBhcyBkZXNjcmliZWQgaW4gdGhlIGNvbW1pdCBtZXNzYWdlcy4KClRoYW5r
cywKWXUgR2Fv

