Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809650;
	b=hVNJV6XGMDj7g65/gYsOWI9G6niUc3aKlQChRwZRDqxcYkxLJlXw1pEyp8wUWZuRIejT
	 QgCKss3ckA7hXP5WfyoisCwYsDyL50G1EYZT/w0LPIc3va69bSIr6BCI0cgMQR1TDbX3Z
	 bbBrEW0rxaH0X39gqnBOZd9jMF/vEpW5GicJYgpSLEcM1T6NuE9cWXYbgeclhc8feaopu
	 pISSFGyKyuH9zSQNtqcMGsFsGGLCZhZKyc73N4fEp3qN/CYsJJ85ky8PllfQpTGI7YyEe
	 yUPn+3eNvaeQbRztUveYml3RJp0EEz8HWIAQp15XdY+zC+qLDGkgO5S9vL+u25OUNLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809650;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=xxmdnTTCGJO1XwGvcTnc2xgYLIwefjYHdBDiy5m3kuM=;
	b=MAivgCPuzq/UtuDUbSe57cpJtG4XTT1984O989mlyqy0XmKiApqViH4WoNrNGK9bVYRs
	 fM5lZW59or/Lkvs6hLKLyHIwtIBO639y98DE8CQKz9gxX8oR75kVpbCw+TrDH+Fett9AV
	 z+uztpJa5LYobRJHJIY9WL55321E00vBLONnoBKhikjCDdCbIr8UJzSFctC+YRAO/E8SA
	 8FRZGgs0geARuLTY8Nl8JLs3yCslcLyRpjRN1C9i/2lgmSi5+q00pbb1yRvqp7+BO+DxF
	 GIg3EilDJAIbktFpadTDO2C85sv/eM6usM0H/EcJwNRLgP+wLwrRUjDUPnt4rCgV0dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=CxXZQ7Yd;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C79E606A692
	for <ipsec@lists.linux.dev>; Wed,  9 Dec 2026 09:47:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C79E606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=CxXZQ7Yd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809648;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xxmdnTTCGJO1XwGvcTnc2xgYLIwefjYHdBDiy5m3kuM=;
	b=CxXZQ7YdZjWGO6wA+rmw04xjpUT05L2N4rhyCtEJMPaoC/DLmQLc+v3fbt18+v8H
	6kKJkBlFDe6GJfxaz8mUy49ZqKw85XoFnJeT34RK6KFyGigrwyFOlhKagARCaihgQVy
	eFax8zVIzumraJd9GdUKnVToeEcIeE4z8UrecoZY=
From: Customer Billing <support@mslogicmx.net>
To: ipsec@lists.linux.dev
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8B?=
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
Message-ID: <010001a25a336995-7dc24dbf-40b4-4b74-95c9-f40e3b24ac79-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:47:28 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8D
